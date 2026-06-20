module Fastbi
  module Services
    class KpiService < BaseService
      def create(code:, name:, organization_name:, category:, current_value:, target_value:,
                 unit:, reporting_period:, alert_enabled: false, alert_threshold: nil)
        payload = {
          code: code, name: name, organization_name: organization_name,
          category: category, current_value: current_value, target_value: target_value,
          unit: unit, reporting_period: reporting_period,
          alert_enabled: alert_enabled, alert_threshold: alert_threshold
        }.compact
        @conn.post("/kpis", payload)
      end

      def get(code, organization_name)
        @conn.get("/kpis/#{code}", organization_name: organization_name)
      end

      def update(code, organization_name:, **attrs)
        @conn.put("/kpis/#{code}", { organization_name: organization_name }.merge(attrs).compact)
      end

      def delete(code, organization_name)
        @conn.delete("/kpis/#{code}", organization_name: organization_name)
      end

      def list(organization_name, category: nil, limit: 20, offset: 0, order_by: nil, order_dir: nil)
        params = {
          organization_name: organization_name,
          category: category,
          limit: limit,
          offset: offset,
          order_by: order_by,
          order_dir: order_dir
        }.compact
        @conn.get("/kpis", params)
      end

      def history(code, organization_name, limit: 50, offset: 0)
        @conn.get("/kpis/#{code}/history",
                  organization_name: organization_name, limit: limit, offset: offset)
      end
    end
  end
end
