require "spec_helper"

RSpec.describe Fastbi::Client do
  subject(:client) { test_client }

  before { stub_token }

  it "exposes all service accessors" do
    expect(client.auth).to          be_a(Fastbi::Services::AuthService)
    expect(client.kpis).to          be_a(Fastbi::Services::KpiService)
    expect(client.analytics).to     be_a(Fastbi::Services::AnalyticsService)
    expect(client.dashboards).to    be_a(Fastbi::Services::DashboardService)
    expect(client.connections).to   be_a(Fastbi::Services::ConnectionService)
    expect(client.reports).to       be_a(Fastbi::Services::ReportService)
    expect(client.exports).to       be_a(Fastbi::Services::ExportService)
    expect(client.revenue).to       be_a(Fastbi::Services::RevenueService)
    expect(client.gross_margin).to  be_a(Fastbi::Services::GrossMarginService)
    expect(client.sales).to         be_a(Fastbi::Services::SalesService)
    expect(client.ml).to            be_a(Fastbi::Services::MlService)
    expect(client.accounting).to    be_a(Fastbi::Services::AccountingService)
    expect(client.ai).to            be_a(Fastbi::Services::AiService)
    expect(client.mcp).to           be_a(Fastbi::Services::McpService)
    expect(client.organizations).to be_a(Fastbi::Services::OrganizationService)
    expect(client.stream).to        be_a(Fastbi::Services::StreamService)
  end

  it "returns the same service instance on repeated calls (memoization)" do
    expect(client.kpis).to equal(client.kpis)
  end
end
