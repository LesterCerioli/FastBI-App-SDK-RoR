module Fastbi
  module Services
    class AiService < BaseService
      # Customer behavior

      def customer_tiers
        @conn.get("/ai/customers/tiers")
      end

      def at_risk_customers
        @conn.get("/ai/customers/at-risk")
      end

      def customer_segments
        @conn.get("/ai/customers/segments")
      end

      def churn_signals
        @conn.get("/ai/customers/churn-signals")
      end

      # Financial analysis

      def cogs_breakdown
        @conn.get("/ai/financial/cogs-breakdown")
      end

      def margin_by_dimension
        @conn.get("/ai/financial/margin-by-dimension")
      end

      def margin_leaks
        @conn.get("/ai/financial/margin-leaks")
      end

      def channel_profitability
        @conn.get("/ai/financial/channel-profitability")
      end

      def period_comparison
        @conn.get("/ai/financial/period-comparison")
      end

      # KPI intelligence

      def kpi_deviations
        @conn.get("/ai/kpis/deviations")
      end

      def sustained_kpi_deviations
        @conn.get("/ai/kpis/sustained-deviations")
      end

      def kpi_trends
        @conn.get("/ai/kpis/trends")
      end

      def correlate_kpis
        @conn.get("/ai/kpis/correlations")
      end

      # Product portfolio

      def bcg_matrix
        @conn.get("/ai/products/bcg-matrix")
      end

      def margin_vs_target
        @conn.get("/ai/products/margin-vs-target")
      end

      def product_lifecycle
        @conn.get("/ai/products/lifecycle")
      end

      def underperforming_products
        @conn.get("/ai/products/underperforming")
      end

      # Intelligence aggregator

      def top_patterns
        @conn.get("/ai/intelligence/top-patterns")
      end

      def insight_effectiveness
        @conn.get("/ai/intelligence/insight-effectiveness")
      end

      def anomaly_severity_distribution
        @conn.get("/ai/intelligence/anomaly-severity")
      end

      def learning_confidence_distribution
        @conn.get("/ai/intelligence/learning-confidence")
      end

      def organization_health_score
        @conn.get("/ai/intelligence/health-score")
      end

      def active_insights
        @conn.get("/ai/intelligence/active-insights")
      end

      # Workflow behavior

      def accounting_workflow_status
        @conn.get("/ai/workflows/accounting/status")
      end

      def blocked_accounting_workflows
        @conn.get("/ai/workflows/accounting/blocked")
      end

      def accounting_completion_by_year
        @conn.get("/ai/workflows/accounting/completion-by-year")
      end

      def sales_workflow_status
        @conn.get("/ai/workflows/sales/status")
      end

      # Agent tasks

      def task_throughput
        @conn.get("/ai/tasks/throughput")
      end

      def task_backlog
        @conn.get("/ai/tasks/backlog")
      end

      def task_failure_patterns
        @conn.get("/ai/tasks/failure-patterns")
      end

      def task_duration_benchmarks
        @conn.get("/ai/tasks/duration-benchmarks")
      end

      # Automotive

      def fleet_utilization
        @conn.get("/ai/automotive/fleet-utilization")
      end

      def overdue_rentals
        @conn.get("/ai/automotive/overdue-rentals")
      end

      def rental_duration_patterns
        @conn.get("/ai/automotive/rental-duration")
      end

      def automotive_status_comparison
        @conn.get("/ai/automotive/status-comparison")
      end

      # Feedback analysis

      def feedback_sentiment
        @conn.get("/ai/feedback/sentiment")
      end

      def insight_action_rate
        @conn.get("/ai/feedback/insight-action-rate")
      end

      def analysis_patterns
        @conn.get("/ai/feedback/analysis-patterns")
      end

      def dataset_profile
        @conn.get("/ai/feedback/dataset-profile")
      end

      # Report run analysis

      def run_status_distribution
        @conn.get("/ai/report-runs/status-distribution")
      end

      def stage_bottlenecks
        @conn.get("/ai/report-runs/stage-bottlenecks")
      end

      def failure_rate
        @conn.get("/ai/report-runs/failure-rate")
      end

      def delivery_time_trend
        @conn.get("/ai/report-runs/delivery-trend")
      end
    end
  end
end
