#!/usr/bin/env ruby
# frozen_string_literal: true

# Demonstrates all AI analysis endpoints:
# customers, financial, KPIs, products, intelligence, workflows, tasks,
# automotive, feedback, and report-run metrics.
# All endpoints use pure statistical analysis / RAG — no external LLM calls.
#
# Prerequisites:
#   export FASTBI_BASE_URL=http://localhost:3050/api/v1
#   export FASTBI_CLIENT_ID=your_client_id
#   export FASTBI_SECRET=your_secret
#
# Run: ruby examples/ai_intelligence.rb

require_relative "../lib/fastbi"

client = Fastbi::Client.new(
  Fastbi::Config.new(
    base_url:  ENV.fetch("FASTBI_BASE_URL"),
    client_id: ENV.fetch("FASTBI_CLIENT_ID"),
    secret:    ENV.fetch("FASTBI_SECRET")
  )
)

puts "=== Customer Intelligence ==="
puts client.ai.at_risk_customers
puts client.ai.customer_segments
puts client.ai.churn_signals

puts "\n=== Financial Analysis ==="
puts client.ai.cogs_breakdown
puts client.ai.margin_leaks
puts client.ai.channel_profitability

puts "\n=== KPI Intelligence ==="
puts client.ai.kpi_deviations
puts client.ai.correlate_kpis
puts client.ai.kpi_trends

puts "\n=== Product Portfolio ==="
puts client.ai.bcg_matrix
puts client.ai.underperforming_products
puts client.ai.product_lifecycle

puts "\n=== Organization Health ==="
puts client.ai.organization_health_score
puts client.ai.top_patterns
puts client.ai.active_insights

puts "\n=== Automotive Fleet ==="
puts client.ai.fleet_utilization
puts client.ai.overdue_rentals
puts client.ai.rental_duration_patterns

puts "\n=== Workflow Behavior ==="
puts client.ai.accounting_workflow_status
puts client.ai.blocked_accounting_workflows
puts client.ai.sales_workflow_status

puts "\n=== Report Run Analytics ==="
puts client.ai.run_status_distribution
puts client.ai.stage_bottlenecks
puts client.ai.failure_rate
puts client.ai.delivery_time_trend
