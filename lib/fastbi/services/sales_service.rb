module Fastbi
  module Services
    class SalesService < BaseService
      def ask(question:, organization_name:, **opts)
        @conn.post("/sales/ask", { question: question, organization_name: organization_name }.merge(opts).compact)
      end

      def retrieve_context(query:, **opts)
        @conn.post("/sales/context", { query: query }.merge(opts).compact)
      end

      def discover_tables
        @conn.get("/sales/tables")
      end

      def predict_trend(organization_name:, months_ahead: 3, region: nil, **opts)
        payload = {
          organization_name: organization_name,
          months_ahead: months_ahead,
          region: region
        }.merge(opts).compact
        @conn.post("/sales/predict", payload)
      end

      def insights
        @conn.get("/sales/insights")
      end

      def health
        @conn.get("/sales/health")
      end
    end
  end
end
