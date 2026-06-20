require "spec_helper"

RSpec.describe Fastbi::Services::KpiService do
  let(:client) { test_client }
  let(:base)   { "http://localhost:3050/api/v1" }

  before { stub_token }

  describe "#create" do
    it "POST /kpis and returns the parsed response" do
      stub_request(:post, "#{base}/kpis")
        .to_return(status: 201, body: { id: "abc", code: "NET_MARGIN" }.to_json,
                   headers: { "Content-Type" => "application/json" })

      result = client.kpis.create(
        code: "NET_MARGIN", name: "Net Profit Margin",
        organization_name: "Acme Corp", category: "financial",
        current_value: 18.5, target_value: 22.0,
        unit: "%", reporting_period: "quarterly"
      )
      expect(result["code"]).to eq("NET_MARGIN")
    end
  end

  describe "#get" do
    it "GET /kpis/:code with organization_name query param" do
      stub_request(:get, "#{base}/kpis/NET_MARGIN")
        .with(query: { "organization_name" => "Acme Corp" })
        .to_return(status: 200, body: { code: "NET_MARGIN", current_value: 18.5 }.to_json,
                   headers: { "Content-Type" => "application/json" })

      result = client.kpis.get("NET_MARGIN", "Acme Corp")
      expect(result["current_value"]).to eq(18.5)
    end
  end

  describe "#delete" do
    it "DELETE /kpis/:code" do
      stub_request(:delete, "#{base}/kpis/NET_MARGIN")
        .with(query: { "organization_name" => "Acme Corp" })
        .to_return(status: 204, body: "")

      expect { client.kpis.delete("NET_MARGIN", "Acme Corp") }.not_to raise_error
    end
  end

  describe "#list" do
    it "GET /kpis with filter params" do
      stub_request(:get, "#{base}/kpis")
        .with(query: hash_including("organization_name" => "Acme Corp", "category" => "financial"))
        .to_return(status: 200, body: { total: 3, data: [] }.to_json,
                   headers: { "Content-Type" => "application/json" })

      result = client.kpis.list("Acme Corp", category: "financial")
      expect(result["total"]).to eq(3)
    end
  end

  describe "#history" do
    it "GET /kpis/:code/history" do
      stub_request(:get, "#{base}/kpis/NET_MARGIN/history")
        .to_return(status: 200, body: { total: 5, entries: [] }.to_json,
                   headers: { "Content-Type" => "application/json" })

      result = client.kpis.history("NET_MARGIN", "Acme Corp")
      expect(result["total"]).to eq(5)
    end
  end
end
