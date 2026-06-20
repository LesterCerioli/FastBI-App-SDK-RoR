#!/usr/bin/env ruby
# frozen_string_literal: true

# Demonstrates real-time SSE streams for KPIs, anomalies, and aggregation pipelines.
# The block passed to each stream method receives SseEvent structs and runs
# until the block returns or raises StopIteration.
#
# Prerequisites:
#   export FASTBI_BASE_URL=http://localhost:3050/api/v1
#   export FASTBI_CLIENT_ID=your_client_id
#   export FASTBI_SECRET=your_secret
#
# Run: ruby examples/streaming.rb

require_relative "../lib/fastbi"

client = Fastbi::Client.new(
  Fastbi::Config.new(
    base_url:  ENV.fetch("FASTBI_BASE_URL"),
    client_id: ENV.fetch("FASTBI_CLIENT_ID"),
    secret:    ENV.fetch("FASTBI_SECRET")
  )
)

# Live KPI feed — collect first 10 events then stop
puts "=== KPI Stream (first 10 events) ==="
count = 0
client.stream.kpis do |event|
  puts "[#{event.event}] #{event.data}"
  count += 1
  raise StopIteration if count >= 10
end

# Anomaly monitoring for a specific org
puts "\n=== Anomaly Stream for 'Acme Corp' (first 5 events) ==="
count = 0
client.stream.anomalies_by_org("Acme Corp") do |event|
  puts "ANOMALY [#{event.event}] #{event.data}"
  count += 1
  raise StopIteration if count >= 5
end

# Create and stream an aggregation pipeline
client.stream.create_pipeline(name: "revenue-agg", organization_name: "Acme Corp")

puts "\n=== Pipeline Stream 'revenue-agg' (first 20 events) ==="
count = 0
client.stream.stream_pipeline("revenue-agg") do |event|
  puts "[#{event.event}] #{event.data}"
  count += 1
  raise StopIteration if count >= 20
end

client.stream.stop_pipeline("revenue-agg")
puts "Pipeline stopped."
