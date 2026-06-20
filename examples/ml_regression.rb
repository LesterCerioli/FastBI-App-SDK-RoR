#!/usr/bin/env ruby
# frozen_string_literal: true

# Demonstrates the machine-learning linear regression workflow:
# train → inspect model info → single prediction → batch prediction.
#
# Prerequisites:
#   export FASTBI_BASE_URL=http://localhost:3050/api/v1
#   export FASTBI_CLIENT_ID=your_client_id
#   export FASTBI_SECRET=your_secret
#
# Run: ruby examples/ml_regression.rb

require_relative "../lib/fastbi"

client = Fastbi::Client.new(
  Fastbi::Config.new(
    base_url:  ENV.fetch("FASTBI_BASE_URL"),
    client_id: ENV.fetch("FASTBI_CLIENT_ID"),
    secret:    ENV.fetch("FASTBI_SECRET")
  )
)

# Train a linear regression model
client.ml.train_linear_regression(
  features: [[1.0, 2.0], [3.0, 4.0], [5.0, 6.0], [7.0, 8.0]],
  labels:   [10.0, 20.0, 30.0, 40.0]
)
puts "Model trained."

# Inspect model info
info = client.ml.model_info
puts "Model info: #{info}"

# Single prediction
prediction = client.ml.predict_linear_regression(features: [5.0, 6.0])
puts "Prediction: #{prediction}"

# Batch prediction
batch = client.ml.batch_predict_linear_regression(
  inputs: [
    [1.0, 2.0],
    [3.0, 4.0],
    [9.0, 10.0]
  ]
)
puts "Batch predictions: #{batch}"

# Health check
health = client.ml.health
puts "ML service health: #{health}"
