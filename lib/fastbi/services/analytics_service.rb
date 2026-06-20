module Fastbi
  module Services
    class AnalyticsService < BaseService
      def revenue_insights(start_date: nil, end_date: nil, region: nil, category: nil)
        params = { start_date: start_date, end_date: end_date, region: region, category: category }.compact
        @conn.get("/analytics/revenue-insights", params)
      end

      def expansion_opportunities
        @conn.get("/analytics/expansion-opportunities")
      end

      def optimize_product_mix(organization_name:)
        @conn.post("/analytics/product-mix", organization_name: organization_name)
      end

      def forecast_revenue(organization_name:, months_ahead: 6, include_external_factors: false)
        @conn.post("/analytics/forecast",
                   organization_name: organization_name,
                   months_ahead: months_ahead,
                   include_external_factors: include_external_factors)
      end
    end
  end
end
