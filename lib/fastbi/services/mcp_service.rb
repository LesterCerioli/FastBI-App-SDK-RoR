module Fastbi
  module Services
    class McpService < BaseService
      # Analytics

      def analyze_kpis(organization_name:, start_date: nil, end_date: nil, **opts)
        @conn.post("/mcp/analytics/kpis",
                   { organization_name: organization_name, start_date: start_date, end_date: end_date }.merge(opts).compact)
      end

      def analyze_revenue(organization_name:, start_date: nil, end_date: nil, **opts)
        @conn.post("/mcp/analytics/revenue",
                   { organization_name: organization_name, start_date: start_date, end_date: end_date }.merge(opts).compact)
      end

      def analyze_sales(organization_name:, start_date: nil, end_date: nil, **opts)
        @conn.post("/mcp/analytics/sales",
                   { organization_name: organization_name, start_date: start_date, end_date: end_date }.merge(opts).compact)
      end

      def analyze_products(organization_name:, start_date: nil, end_date: nil, **opts)
        @conn.post("/mcp/analytics/products",
                   { organization_name: organization_name, start_date: start_date, end_date: end_date }.merge(opts).compact)
      end

      def full_analysis(organization_name:, start_date: nil, end_date: nil, max_skills: nil, **opts)
        payload = {
          organization_name: organization_name,
          start_date: start_date,
          end_date: end_date,
          max_skills: max_skills
        }.merge(opts).compact
        @conn.post("/mcp/analytics/full", payload)
      end

      # Insights

      def detect_anomalies(organization_name:, start_date: nil, end_date: nil, **opts)
        @conn.post("/mcp/insights/anomalies",
                   { organization_name: organization_name, start_date: start_date, end_date: end_date }.merge(opts).compact)
      end

      def diagnose_decline(organization_name:, start_date: nil, end_date: nil, **opts)
        @conn.post("/mcp/insights/decline",
                   { organization_name: organization_name, start_date: start_date, end_date: end_date }.merge(opts).compact)
      end

      def generate_narrative(organization_name:, language: "en", **opts)
        @conn.post("/mcp/insights/narrative",
                   { organization_name: organization_name, language: language }.merge(opts).compact)
      end

      # Orchestration

      def route_query(query:, top_k: 5)
        @conn.post("/mcp/orchestrate/route", query: query, top_k: top_k)
      end

      def execute_goal(organization_name:, goal:, start_date: nil, end_date: nil, **opts)
        @conn.post("/mcp/orchestrate/execute", {
          organization_name: organization_name,
          goal: goal,
          start_date: start_date,
          end_date: end_date
        }.merge(opts).compact)
      end

      def rebuild_index(**opts)
        @conn.post("/mcp/orchestrate/rebuild", opts.compact)
      end
    end
  end
end
