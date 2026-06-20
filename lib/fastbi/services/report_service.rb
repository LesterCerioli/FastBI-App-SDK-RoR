module Fastbi
  module Services
    class ReportService < BaseService
      # Report runs

      def create_run(template_name:, organization_name:, **opts)
        @conn.post("/reports/runs", { template_name: template_name, organization_name: organization_name }.merge(opts).compact)
      end

      def list_runs
        @conn.get("/reports/runs")
      end

      def transition_run(created_at, target_stage:)
        @conn.post("/reports/runs/#{created_at}/transition", target_stage: target_stage)
      end

      def approve_review(run_id, approved_by:, comment: nil)
        @conn.post("/reports/runs/#{run_id}/approve",
                   { approved_by: approved_by, comment: comment }.compact)
      end

      # Detailed review operations

      def get_review(run_id)
        @conn.get("/reports/runs/#{run_id}/review")
      end

      def approve_review_detailed(run_id, approved_by:, comment: nil)
        @conn.post("/reports/runs/#{run_id}/review/approve",
                   { approved_by: approved_by, comment: comment }.compact)
      end

      def reject_review(run_id, rejected_by:, reason: nil)
        @conn.post("/reports/runs/#{run_id}/review/reject",
                   { rejected_by: rejected_by, reason: reason }.compact)
      end

      def override_section(run_id, section_id, **attrs)
        @conn.put("/reports/runs/#{run_id}/sections/#{section_id}/override", attrs.compact)
      end

      # Narratives

      def generate_narrative(run_id:, organization_name:, language: "en")
        @conn.post("/reports/narratives/generate",
                   run_id: run_id, organization_name: organization_name, language: language)
      end

      def narrative_sections(run_id)
        @conn.get("/reports/narratives/#{run_id}")
      end

      # Schedules

      def create_schedule(name:, template_name:, cron_expr:, **opts)
        @conn.post("/reports/schedules",
                   { name: name, template_name: template_name, cron_expr: cron_expr }.merge(opts).compact)
      end

      def list_schedules
        @conn.get("/reports/schedules")
      end

      def get_schedule(name)
        @conn.get("/reports/schedules/#{name}")
      end

      def update_schedule(name, **attrs)
        @conn.put("/reports/schedules/#{name}", attrs.compact)
      end

      def delete_schedule(name)
        @conn.delete("/reports/schedules/#{name}")
      end

      def trigger_schedule(name)
        @conn.post("/reports/schedules/#{name}/trigger")
      end

      # Job queue

      def list_jobs
        @conn.get("/reports/jobs")
      end

      def get_job(id)
        @conn.get("/reports/jobs/#{id}")
      end

      def queue_metrics
        @conn.get("/reports/jobs/metrics")
      end

      def retry_job(id)
        @conn.post("/reports/jobs/#{id}/retry")
      end

      # Knowledge base (RAG)

      def knowledge_base_sources
        @conn.get("/reports/knowledge-base/sources")
      end

      def reindex_knowledge_base
        @conn.post("/reports/knowledge-base/reindex")
      end

      def retrieve_context(query:, **opts)
        @conn.get("/reports/knowledge-base", { query: query }.merge(opts).compact)
      end
    end
  end
end
