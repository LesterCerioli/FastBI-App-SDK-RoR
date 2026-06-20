module Fastbi
  module Services
    # StreamService wraps all SSE endpoints.
    # Each method yields SseEvent structs as they arrive from the server.
    # The connection stays open until the block returns or raises StopIteration.
    #
    # Example:
    #   client.stream.kpis { |event| puts "#{event.event}: #{event.data}" }
    class StreamService < BaseService
      def events(&block)
        @conn.stream_sse("/stream/events", &block)
      end

      def health(&block)
        @conn.stream_sse("/stream/health", &block)
      end

      # KPI streams

      def kpis(&block)
        @conn.stream_sse("/stream/kpis", &block)
      end

      def kpi_by_code(code, &block)
        @conn.stream_sse("/stream/kpis/#{code}", &block)
      end

      # Anomaly streams

      def anomalies(&block)
        @conn.stream_sse("/stream/anomalies", &block)
      end

      def trigger_anomaly_scan
        @conn.post("/stream/anomalies/trigger")
      end

      def anomalies_by_org(organization_name, &block)
        @conn.stream_sse("/stream/anomalies/#{URI.encode_www_form_component(organization_name)}", &block)
      end

      # Aggregation pipelines

      def create_pipeline(name:, organization_name:, **opts)
        @conn.post("/stream/pipelines", { name: name, organization_name: organization_name }.merge(opts).compact)
      end

      def list_pipelines
        @conn.get("/stream/pipelines")
      end

      def stream_pipeline(name, &block)
        @conn.stream_sse("/stream/pipelines/#{name}", &block)
      end

      def pipeline_result(name)
        @conn.get("/stream/pipelines/#{name}/result")
      end

      def stop_pipeline(name)
        @conn.delete("/stream/pipelines/#{name}")
      end

      # Live metrics

      def metrics(&block)
        @conn.stream_sse("/stream/metrics", &block)
      end

      def metrics_snapshot
        @conn.get("/stream/metrics/snapshot")
      end

      # Report streams

      def generate_report(template_name:, organization_name:, **opts, &block)
        @conn.post("/stream/reports/generate",
                   { template_name: template_name, organization_name: organization_name }.merge(opts).compact)
      end

      def stream_report(job_name, &block)
        @conn.stream_sse("/stream/reports/#{job_name}", &block)
      end

      def report_status(job_name)
        @conn.get("/stream/reports/#{job_name}/status")
      end

      def stream_run_state(created_at, &block)
        @conn.stream_sse("/stream/reports/runs/#{created_at}", &block)
      end
    end
  end
end
