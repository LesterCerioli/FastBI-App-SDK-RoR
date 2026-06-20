#!/usr/bin/env ruby
# frozen_string_literal: true

# Demonstrates full KPI lifecycle: create → read → update → list → history → delete.
#
# Prerequisites:
#   export FASTBI_BASE_URL=http://localhost:3050/api/v1
#   export FASTBI_CLIENT_ID=your_client_id
#   export FASTBI_SECRET=your_secret
#
# Run: ruby examples/kpi_lifecycle.rb

require_relative "../lib/fastbi"

client = Fastbi::Client.new(
  Fastbi::Config.new(
    base_url:  ENV.fetch("FASTBI_BASE_URL"),
    client_id: ENV.fetch("FASTBI_CLIENT_ID"),
    secret:    ENV.fetch("FASTBI_SECRET")
  )
)

org = "Acme Corp"

# Create
kpi = client.kpis.create(
  code:             "NET_MARGIN",
  name:             "Net Profit Margin",
  organization_name: org,
  category:         "financial",
  current_value:    18.5,
  target_value:     22.0,
  unit:             "%",
  reporting_period: "quarterly",
  alert_enabled:    true,
  alert_threshold:  15.0
)
puts "Created  KPI: #{kpi["code"]} (id=#{kpi["id"]})"

# Read
fetched = client.kpis.get("NET_MARGIN", org)
puts format("Fetched  KPI: %.2f / %.2f %s",
            fetched["current_value"], fetched["target_value"], fetched["unit"])

# Update
updated = client.kpis.update("NET_MARGIN", organization_name: org, current_value: 19.1)
puts format("Updated  KPI: current_value=%.2f", updated["current_value"])

# List with filters
list = client.kpis.list(org, category: "financial", limit: 20, order_by: "created_at", order_dir: "DESC")
puts "Listed   KPIs: #{list["total"]} total"

# History
history = client.kpis.history("NET_MARGIN", org, limit: 10)
puts "History  entries: #{history["total"]}"

# Delete
client.kpis.delete("NET_MARGIN", org)
puts "Deleted  KPI: NET_MARGIN"
