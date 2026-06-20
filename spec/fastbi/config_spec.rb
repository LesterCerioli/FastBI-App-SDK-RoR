require "spec_helper"

RSpec.describe Fastbi::Config do
  it "raises ConfigurationError when client_id is missing" do
    expect {
      described_class.new(client_id: "", secret: "s")
    }.to raise_error(Fastbi::ConfigurationError, /client_id/)
  end

  it "raises ConfigurationError when secret is missing" do
    expect {
      described_class.new(client_id: "c", secret: "")
    }.to raise_error(Fastbi::ConfigurationError, /secret/)
  end

  it "strips trailing slash from base_url" do
    config = described_class.new(base_url: "http://example.com/api/v1/", client_id: "c", secret: "s")
    expect(config.base_url).to eq("http://example.com/api/v1")
  end

  it "uses sensible defaults" do
    config = described_class.new(client_id: "c", secret: "s")
    expect(config.base_url).to eq(described_class::DEFAULT_BASE_URL)
    expect(config.timeout).to  eq(described_class::DEFAULT_TIMEOUT)
  end
end
