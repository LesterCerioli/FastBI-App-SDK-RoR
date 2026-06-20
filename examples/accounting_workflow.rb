#!/usr/bin/env ruby
# frozen_string_literal: true

# Demonstrates the accounting workflow lifecycle:
# create template → instantiate workflow from template → compliance calendar.
#
# Prerequisites:
#   export FASTBI_BASE_URL=http://localhost:3050/api/v1
#   export FASTBI_CLIENT_ID=your_client_id
#   export FASTBI_SECRET=your_secret
#
# Run: ruby examples/accounting_workflow.rb

require_relative "../lib/fastbi"

client = Fastbi::Client.new(
  Fastbi::Config.new(
    base_url:  ENV.fetch("FASTBI_BASE_URL"),
    client_id: ENV.fetch("FASTBI_CLIENT_ID"),
    secret:    ENV.fetch("FASTBI_SECRET")
  )
)

# Create a tax workflow template
template = client.accounting.create_template(
  name:      "ICMS Monthly",
  category:  "tax",
  structure: { steps: %w[collect calculate file] }
)
puts "Created template: #{template["name"]} (category=#{template["category"]})"

# List all templates
all = client.accounting.all_templates
puts "Total templates: #{Array(all).size}"

# List by category
tax_templates = client.accounting.templates_by_category("tax")
puts "Tax templates: #{Array(tax_templates).size}"

# Instantiate a workflow for fiscal year 2025
workflow = client.accounting.create_workflow_from_template(
  template_name:     "ICMS Monthly",
  template_category: "tax",
  fiscal_year:       2025
)
puts "Workflow created: #{workflow}"

# Fetch workflows for 2025
workflows = client.accounting.workflows_by_fiscal_year(2025)
puts "Workflows in 2025: #{Array(workflows).size}"

# Compliance calendar
calendar = client.accounting.compliance_calendar("2025")
puts "Compliance calendar: #{calendar}"
