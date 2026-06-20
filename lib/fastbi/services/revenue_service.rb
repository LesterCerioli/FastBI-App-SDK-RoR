module Fastbi
  module Services
    class RevenueService < BaseService
      def executive_report
        @conn.get("/reports/revenue/executive")
      end

      def regional_report(region)
        @conn.get("/reports/revenue/regional/#{region}")
      end

      def business_unit_report(business_unit)
        @conn.get("/reports/revenue/business-unit/#{business_unit}")
      end

      def calculate(organization_name:, **opts)
        @conn.post("/reports/revenue/calculate", { organization_name: organization_name }.merge(opts).compact)
      end

      def time_series(organization_name:, start_date: nil, end_date: nil)
        params = { organization_name: organization_name, start_date: start_date, end_date: end_date }.compact
        @conn.get("/reports/revenue/time-series", params)
      end
    end
  end
end
