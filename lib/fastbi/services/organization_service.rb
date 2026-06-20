module Fastbi
  module Services
    class OrganizationService < BaseService
      def create_brand_config(organization_name:, primary_color: nil, logo_url: nil, **attrs)
        payload = { organization_name: organization_name, primary_color: primary_color, logo_url: logo_url }
                  .merge(attrs).compact
        @conn.post("/organizations/brand", payload)
      end

      def update_brand_config(organization_name, **attrs)
        @conn.put("/organizations/brand", { organization_name: organization_name }.merge(attrs).compact)
      end

      def brand_config(organization_name)
        @conn.get("/organizations/brand", organization_name: organization_name)
      end
    end
  end
end
