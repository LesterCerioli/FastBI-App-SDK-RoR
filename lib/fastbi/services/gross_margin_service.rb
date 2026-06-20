module Fastbi
  module Services
    class GrossMarginService < BaseService
      def overall
        @conn.get("/reports/gross-margin")
      end

      def by_product
        @conn.get("/reports/gross-margin/by-product")
      end

      def by_customer_tier
        @conn.get("/reports/gross-margin/by-customer-tier")
      end

      def by_region
        @conn.get("/reports/gross-margin/by-region")
      end

      def by_channel
        @conn.get("/reports/gross-margin/by-channel")
      end

      def forecast
        @conn.get("/reports/gross-margin/forecast")
      end
    end
  end
end
