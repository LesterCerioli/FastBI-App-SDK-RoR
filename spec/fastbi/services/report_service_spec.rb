require "spec_helper"

RSpec.describe Fastbi::Services::ReportService do
  let(:client) { test_client }
  let(:base)   { "http://localhost:3050/api/v1" }

  before { stub_token }

  describe "#create_run" do
    it "POST /reports/runs" do
      stub_request(:post, "#{base}/reports/runs")
        .to_return(status: 201,
                   body: { id: "run-1", stage: "draft", created_at: "2025-06-01T00:00:00Z" }.to_json,
                   headers: { "Content-Type" => "application/json" })

      run = client.reports.create_run(template_name: "monthly-financial", organization_name: "Acme Corp")
      expect(run["stage"]).to eq("draft")
    end
  end

  describe "#transition_run" do
    it "POST /reports/runs/:created_at/transition" do
      stub_request(:post, "#{base}/reports/runs/2025-06-01T00:00:00Z/transition")
        .to_return(status: 200,
                   body: { id: "run-1", stage: "in_review" }.to_json,
                   headers: { "Content-Type" => "application/json" })

      result = client.reports.transition_run("2025-06-01T00:00:00Z", target_stage: "in_review")
      expect(result["stage"]).to eq("in_review")
    end
  end

  describe "#create_schedule" do
    it "POST /reports/schedules" do
      stub_request(:post, "#{base}/reports/schedules")
        .to_return(status: 201,
                   body: { name: "monthly-close", cron_expr: "0 6 1 * *" }.to_json,
                   headers: { "Content-Type" => "application/json" })

      schedule = client.reports.create_schedule(
        name: "monthly-close", template_name: "monthly-financial", cron_expr: "0 6 1 * *"
      )
      expect(schedule["cron_expr"]).to eq("0 6 1 * *")
    end
  end
end
