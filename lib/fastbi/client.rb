require_relative "config"
require_relative "error"
require_relative "auth/token_manager"
require_relative "http/connection"
require_relative "services/base_service"
require_relative "services/auth_service"
require_relative "services/kpi_service"
require_relative "services/analytics_service"
require_relative "services/dashboard_service"
require_relative "services/connection_service"
require_relative "services/report_service"
require_relative "services/export_service"
require_relative "services/revenue_service"
require_relative "services/gross_margin_service"
require_relative "services/sales_service"
require_relative "services/ml_service"
require_relative "services/accounting_service"
require_relative "services/ai_service"
require_relative "services/mcp_service"
require_relative "services/organization_service"
require_relative "services/stream_service"

module Fastbi
  class Client
    def initialize(config)
      @config        = config
      @token_manager = Auth::TokenManager.new(config)
      @conn          = Http::Connection.new(config, @token_manager)
    end

    def auth         = @auth         ||= Services::AuthService.new(@conn)
    def kpis         = @kpis         ||= Services::KpiService.new(@conn)
    def analytics    = @analytics    ||= Services::AnalyticsService.new(@conn)
    def dashboards   = @dashboards   ||= Services::DashboardService.new(@conn)
    def connections  = @connections  ||= Services::ConnectionService.new(@conn)
    def reports      = @reports      ||= Services::ReportService.new(@conn)
    def exports      = @exports      ||= Services::ExportService.new(@conn)
    def revenue      = @revenue      ||= Services::RevenueService.new(@conn)
    def gross_margin = @gross_margin ||= Services::GrossMarginService.new(@conn)
    def sales        = @sales        ||= Services::SalesService.new(@conn)
    def ml           = @ml           ||= Services::MlService.new(@conn)
    def accounting   = @accounting   ||= Services::AccountingService.new(@conn)
    def ai           = @ai           ||= Services::AiService.new(@conn)
    def mcp          = @mcp          ||= Services::McpService.new(@conn)
    def organizations = @organizations ||= Services::OrganizationService.new(@conn)
    def stream       = @stream       ||= Services::StreamService.new(@conn)
  end
end
