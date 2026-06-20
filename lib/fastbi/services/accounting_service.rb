module Fastbi
  module Services
    class AccountingService < BaseService
      # Templates

      def create_template(name:, category:, structure: {}, **opts)
        @conn.post("/accounting/templates",
                   { name: name, category: category, structure: structure }.merge(opts).compact)
      end

      def all_templates
        @conn.get("/accounting/templates")
      end

      def templates_by_category(category)
        @conn.get("/accounting/templates/category/#{category}")
      end

      def templates_by_tax_regime(tax_regime)
        @conn.get("/accounting/templates/tax-regime/#{tax_regime}")
      end

      def update_template(name, **attrs)
        @conn.put("/accounting/templates/#{name}", attrs.compact)
      end

      # Workflows

      def create_workflow_from_template(template_name:, template_category:, fiscal_year:, **opts)
        @conn.post("/accounting/workflows", {
          template_name: template_name,
          template_category: template_category,
          fiscal_year: fiscal_year
        }.merge(opts).compact)
      end

      def workflows_by_fiscal_year(fiscal_year)
        @conn.get("/accounting/workflows/#{fiscal_year}")
      end

      def compliance_calendar(fiscal_year)
        @conn.get("/accounting/compliance-calendar/#{fiscal_year}")
      end
    end
  end
end
