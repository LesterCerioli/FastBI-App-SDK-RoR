module Fastbi
  module Services
    class ExportService < BaseService
      # Excel

      def export_excel(run_id, organization_name:, **opts)
        @conn.post("/reports/runs/#{run_id}/artifacts/excel",
                   { organization_name: organization_name }.merge(opts).compact)
      end

      def excel_artifact_info(run_id)
        @conn.get("/reports/runs/#{run_id}/artifacts/excel")
      end

      def download_excel_url(run_id)
        info = excel_artifact_info(run_id)
        info.is_a?(Hash) ? info["download_url"] : nil
      end

      # CSV

      def export_csv(created_at, organization_name:, **opts)
        @conn.post("/reports/runs/#{created_at}/artifacts/csv",
                   { organization_name: organization_name }.merge(opts).compact)
      end

      def csv_artifact_info(created_at)
        @conn.get("/reports/runs/#{created_at}/artifacts/csv")
      end

      def download_csv_url(created_at)
        info = csv_artifact_info(created_at)
        info.is_a?(Hash) ? info["download_url"] : nil
      end

      # CSV export profile per template

      def upsert_csv_profile(template_name, **attrs)
        @conn.post("/reports/templates/#{template_name}/csv-profile", attrs.compact)
      end

      def get_csv_profile(template_name)
        @conn.get("/reports/templates/#{template_name}/csv-profile")
      end

      # PDF

      def render_pdf(run_id, organization_name:, brand_name: nil, **opts)
        payload = { organization_name: organization_name, brand_name: brand_name }.merge(opts).compact
        @conn.post("/reports/runs/#{run_id}/artifacts/pdf", payload)
      end

      def pdf_artifact_info(run_id)
        @conn.get("/reports/runs/#{run_id}/artifacts/pdf")
      end

      def download_pdf_url(run_id)
        info = pdf_artifact_info(run_id)
        info.is_a?(Hash) ? info["download_url"] : nil
      end
    end
  end
end
