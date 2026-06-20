require "webmock/rspec"
require "fastbi"

RSpec.configure do |config|
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end

  config.mock_with :rspec do |mocks|
    mocks.verify_partial_doubles = true
  end

  config.shared_context_metadata_behavior = :apply_to_host_groups
  config.filter_run_when_matching :focus
  config.disable_monkey_patching!
  config.warnings = true
  config.order = :random

  Kernel.srand config.seed
end

def stub_token
  stub_request(:post, "http://localhost:3050/api/v1/auth/token")
    .to_return(
      status: 200,
      body:   { token: "test-jwt", expires_at: (Time.now + 600).iso8601 }.to_json,
      headers: { "Content-Type" => "application/json" }
    )
end

def test_client
  Fastbi::Client.new(
    Fastbi::Config.new(
      base_url:  "http://localhost:3050/api/v1",
      client_id: "test-client",
      secret:    "test-secret"
    )
  )
end
