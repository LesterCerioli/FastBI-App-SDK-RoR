#!/usr/bin/env ruby
# frozen_string_literal: true

# Demonstrates the full report lifecycle:
# create run → transition stages → review → narrative → export → schedule.
#
# Prerequisites:
#   export FASTBI_BASE_URL=http://localhost:3050/api/v1
#   export FASTBI_CLIENT_ID=your_client_id
#   export FASTBI_SECRET=your_secret
#
# Run: ruby examples/report_pipeline.rb

require_relative "../lib/fastbi"

client = Fastbi::Client.new(
  Fastbi::Config.new(
    base_url:  ENV.fetch("FASTBI_BASE_URL"),
    client_id: ENV.fetch("FASTBI_CLIENT_ID"),
    secret:    ENV.fetch("FASTBI_SECRET")
  )
)

org = "Acme Corp"

# 1. Create a report run
run = client.reports.create_run(template_name: "monthly-financial", organization_name: org)
puts "Run created: id=#{run["id"]} stage=#{run["stage"]}"

# 2. Advance to review stage
reviewing = client.reports.transition_run(run["created_at"], target_stage: "in_review")
puts "Transition: #{run["stage"]} → #{reviewing["stage"]}"

# 3. Approve review
approved = client.reports.approve_review(run["id"], approved_by: "cfo@acme.com", comment: "Looks good")
puts "Review approved: #{approved}"

# 4. Generate AI narrative
narrative = client.reports.generate_narrative(
  run_id:            run["id"],
  organization_name: org,
  language:          "en"
)
puts "Narrative sections: #{narrative.keys}"

# 5. Export to Excel
client.exports.export_excel(run["id"], organization_name: org)
puts "Excel URL: #{client.exports.download_excel_url(run["id"])}"

# 6. Render brand-aware PDF
client.exports.render_pdf(run["id"], organization_name: org, brand_name: "acme-brand")
puts "PDF URL: #{client.exports.download_pdf_url(run["id"])}"

# 7. Schedule recurring reports
schedule = client.reports.create_schedule(
  name:          "monthly-close",
  template_name: "monthly-financial",
  cron_expr:     "0 6 1 * *"
)
puts "Schedule: #{schedule["name"]} [#{schedule["cron_expr"]}]"
