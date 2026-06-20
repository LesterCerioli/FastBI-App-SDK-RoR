module Fastbi
  module Services
    class DashboardService < BaseService
      # Templates (global, shared across organizations)

      def create_template(name:, description: nil, **attrs)
        @conn.post("/dashboards/templates", { name: name, description: description }.merge(attrs).compact)
      end

      def list_templates
        @conn.get("/dashboards/templates")
      end

      def get_template(name)
        @conn.get("/dashboards/templates/#{name}")
      end

      def update_template(name, **attrs)
        @conn.put("/dashboards/templates/#{name}", attrs.compact)
      end

      def delete_template(name)
        @conn.delete("/dashboards/templates/#{name}")
      end

      # Organization dashboards

      def create(name:, organization_name:, template_id: nil, **attrs)
        payload = { name: name, organization_name: organization_name, template_id: template_id }.merge(attrs).compact
        @conn.post("/dashboards", payload)
      end

      def list(organization_name: nil)
        params = { organization_name: organization_name }.compact
        @conn.get("/dashboards", params)
      end

      def get(slug)
        @conn.get("/dashboards/#{slug}")
      end

      def update(slug, **attrs)
        @conn.put("/dashboards/#{slug}", attrs.compact)
      end

      def delete(slug)
        @conn.delete("/dashboards/#{slug}")
      end

      # Widgets

      def add_widget(dashboard_slug, title:, type:, config: {})
        @conn.post("/dashboards/#{dashboard_slug}/widgets", title: title, type: type, config: config)
      end

      def list_widgets(dashboard_slug)
        @conn.get("/dashboards/#{dashboard_slug}/widgets")
      end

      def update_widget(dashboard_slug, widget_title, **attrs)
        @conn.put("/dashboards/#{dashboard_slug}/widgets/#{URI.encode_www_form_component(widget_title)}", attrs.compact)
      end

      def delete_widget(dashboard_slug, widget_title)
        @conn.delete("/dashboards/#{dashboard_slug}/widgets/#{URI.encode_www_form_component(widget_title)}")
      end
    end
  end
end
