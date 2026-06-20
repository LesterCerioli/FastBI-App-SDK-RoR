#!/usr/bin/env ruby
# frozen_string_literal: true

# Demonstrates MCP orchestration: full analysis, anomaly detection,
# query routing, decline diagnosis, and goal execution.
#
# Prerequisites:
#   export FASTBI_BASE_URL=http://localhost:3050/api/v1
#   export FASTBI_CLIENT_ID=your_client_id
#   export FASTBI_SECRET=your_secret
#
# Run: ruby examples/mcp_analytics.rb

require_relative "../lib/fastbi"

client = Fastbi::Client.new(
  Fastbi::Config.new(
    base_url:  ENV.fetch("FASTBI_BASE_URL"),
    client_id: ENV.fetch("FASTBI_CLIENT_ID"),
    secret:    ENV.fetch("FASTBI_SECRET")
  )
)

org = "Acme Corp"

# Full analysis across all dimensions
analysis = client.mcp.full_analysis(
  organization_name: org,
  start_date:        "2025-01-01",
  end_date:          "2025-12-31",
  max_skills:        6
)
puts "Full analysis keys: #{analysis.keys}"

# Route a natural language query to the best skill
route = client.mcp.route_query(query: "which KPIs are below target this quarter?", top_k: 5)
puts "Route result: #{route}"

# Detect anomalies
anomalies = client.mcp.detect_anomalies(
  organization_name: org,
  start_date:        "2025-01-01",
  end_date:          "2025-12-31"
)
puts "Anomalies: #{anomalies}"

# Generate narrative
narrative = client.mcp.generate_narrative(organization_name: org, language: "en")
puts "Narrative: #{narrative}"

# Execute a high-level goal
goal = client.mcp.execute_goal(
  organization_name: org,
  goal:              "analyze_kpis",
  start_date:        "2025-01-01",
  end_date:          "2025-12-31"
)
puts "Goal result: #{goal}"
