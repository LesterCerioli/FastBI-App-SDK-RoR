require "spec_helper"

RSpec.describe Fastbi::Services::McpService do
  let(:client) { test_client }
  let(:base)   { "http://localhost:3050/api/v1" }

  before { stub_token }

  describe "#full_analysis" do
    it "POST /mcp/analytics/full" do
      stub_request(:post, "#{base}/mcp/analytics/full")
        .to_return(status: 200, body: { kpis: {}, revenue: {} }.to_json,
                   headers: { "Content-Type" => "application/json" })

      result = client.mcp.full_analysis(
        organization_name: "Acme Corp",
        start_date: "2025-01-01",
        end_date: "2025-12-31",
        max_skills: 6
      )
      expect(result).to have_key("kpis")
    end
  end

  describe "#route_query" do
    it "POST /mcp/orchestrate/route" do
      stub_request(:post, "#{base}/mcp/orchestrate/route")
        .to_return(status: 200, body: { skill: "kpi_analysis" }.to_json,
                   headers: { "Content-Type" => "application/json" })

      result = client.mcp.route_query(query: "which KPIs are below target?", top_k: 3)
      expect(result["skill"]).to eq("kpi_analysis")
    end
  end

  describe "#generate_narrative" do
    it "POST /mcp/insights/narrative" do
      stub_request(:post, "#{base}/mcp/insights/narrative")
        .to_return(status: 200, body: { narrative: "Revenue grew..." }.to_json,
                   headers: { "Content-Type" => "application/json" })

      result = client.mcp.generate_narrative(organization_name: "Acme Corp", language: "en")
      expect(result["narrative"]).to be_a(String)
    end
  end
end
