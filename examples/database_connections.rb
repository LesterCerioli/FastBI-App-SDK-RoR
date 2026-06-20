#!/usr/bin/env ruby
# frozen_string_literal: true

# Demonstrates database connection management:
# register → test → execute query → discover schema → saved queries.
#
# Prerequisites:
#   export FASTBI_BASE_URL=http://localhost:3050/api/v1
#   export FASTBI_CLIENT_ID=your_client_id
#   export FASTBI_SECRET=your_secret
#
# Run: ruby examples/database_connections.rb

require_relative "../lib/fastbi"

client = Fastbi::Client.new(
  Fastbi::Config.new(
    base_url:  ENV.fetch("FASTBI_BASE_URL"),
    client_id: ENV.fetch("FASTBI_CLIENT_ID"),
    secret:    ENV.fetch("FASTBI_SECRET")
  )
)

org = "Acme Corp"

# Register a connection
client.connections.register(
  organization_name: org,
  connection_name:   "prod-db",
  host:              "db.example.com",
  port:              5432,
  database_name:     "analytics",
  username:          "reader",
  password:          "s3cr3t",
  db_type:           "POSTGRES",
  ssl_mode:          "require"
)
puts "Connection registered: prod-db"

# Test connectivity
test_result = client.connections.test("prod-db")
puts "Test result: #{test_result}"

# List connections
connections = client.connections.list
puts "Connections: #{Array(connections).size}"

# Discover tables
tables = client.connections.list_tables("prod-db")
puts "Tables: #{Array(tables).size}"

# Get table schema
schema = client.connections.table_schema("prod-db", "sales")
puts "Schema: #{schema}"

# Execute a query
result = client.connections.execute_query(
  "prod-db",
  organization_name:  org,
  query:              "SELECT product, SUM(revenue) AS total FROM sales GROUP BY product LIMIT 10",
  use_cache:          true,
  cache_ttl_seconds:  300
)
puts "Query rows: #{result}"

# Save a reusable query
client.connections.save_query(
  name:  "top-products",
  query: "SELECT product, SUM(revenue) AS total FROM sales GROUP BY product ORDER BY total DESC LIMIT 10"
)
puts "Query saved."

# List saved queries
saved = client.connections.saved_queries
puts "Saved queries: #{Array(saved).size}"

# Connection stats
stats = client.connections.stats
puts "Stats: #{stats}"
