# FastBI App SDK for Ruby on Rails

A Ruby 4.0.5 client SDK for the [FastBI API](https://fastbi.com) — a Business Intelligence platform with KPI management, AI-powered analytics, MCP orchestration, real-time SSE streaming, and multi-format report export.

> **Authentication**: The FastBI API issues short-lived JWT tokens (10-minute TTL) via `client_id` + `secret`. The SDK obtains and refreshes tokens automatically using a thread-safe `Mutex`. OAuth 2.0 support is planned for a future release.

## Requirements

- Ruby >= 4.0.5
- A running FastBI API instance

The SDK uses only Ruby's standard library (`net/http`, `json`, `uri`, `mutex_m`) — no external runtime dependencies.

## Installation

Add to your `Gemfile`:

```ruby
gem "fastbi-app-sdk-ror", "~> 0.1"
```

Or install directly:

```bash
gem install fastbi-app-sdk-ror
```

## Quick Start

```ruby
require "fastbi"

client = Fastbi::Client.new(
  Fastbi::Config.new(
    base_url:  "https://your-fastbi-instance.com/api/v1",
    client_id: "your-client-id",
    secret:    "your-secret"
  )
)

# The client obtains and refreshes tokens automatically.
kpi = client.kpis.get("REVENUE_GROWTH", "Acme Corp")
puts "Current: #{kpi["current_value"]} / Target: #{kpi["target_value"]}"
```

## Configuration

| Option         | Type      | Default                          | Description                                        |
|----------------|-----------|----------------------------------|----------------------------------------------------|
| `base_url`     | `String`  | `http://localhost:3050/api/v1`   | FastBI API root URL                                |
| `client_id`    | `String`  | —                                | API client identifier (**required**)               |
| `secret`       | `String`  | —                                | API client secret (**required**)                   |
| `timeout`      | `Integer` | `30`                             | Read timeout in seconds                            |
| `open_timeout` | `Integer` | `10`                             | Connection timeout in seconds                      |

### Environment variables

`Fastbi.client` reads credentials from the environment automatically:

```bash
export FASTBI_BASE_URL=http://localhost:3050/api/v1
export FASTBI_CLIENT_ID=your_client_id
export FASTBI_SECRET=your_secret
```

```ruby
# Uses ENV automatically
client = Fastbi.client
```

## Rails Integration

The gem includes a Railtie that registers a `FastBiClient` when Rails detects credentials in `config/application.rb` or `config/environments/*.rb`:

```ruby
# config/application.rb
config.fastbi.base_url  = ENV["FASTBI_BASE_URL"]
config.fastbi.client_id = ENV["FASTBI_CLIENT_ID"]
config.fastbi.secret    = ENV["FASTBI_SECRET"]
```

Inject the configured client anywhere:

```ruby
class ReportingService
  def initialize
    @fastbi = Rails.application.config.fastbi_client
  end

  def kpi(code, org)
    @fastbi.kpis.get(code, org)
  end
end
```

## Authentication

Tokens are obtained automatically before the first authenticated request and refreshed 30 seconds before expiry. You can also manage tokens explicitly:

```ruby
# Generate a token manually
token_response = client.auth.generate_token("my_client", "my_secret")
puts "Expires at: #{token_response["expires_at"]}"

# Validate an existing token
result = client.auth.validate_token(some_token)
puts "Status: #{result["status"]}"  # => "AUTHORIZED"
```

## Services

### KPIs — `client.kpis`

```ruby
# Create
kpi = client.kpis.create(
  code:             "NET_MARGIN",
  name:             "Net Profit Margin",
  organization_name: "Acme Corp",
  category:         "financial",
  current_value:    18.5,
  target_value:     22.0,
  unit:             "%",
  reporting_period: "quarterly",
  alert_enabled:    true,
  alert_threshold:  15.0
)

# Read
kpi = client.kpis.get("NET_MARGIN", "Acme Corp")

# Update
updated = client.kpis.update("NET_MARGIN", organization_name: "Acme Corp", current_value: 19.1)

# Delete
client.kpis.delete("NET_MARGIN", "Acme Corp")

# List with filters
list = client.kpis.list("Acme Corp", category: "financial", limit: 20,
                         order_by: "created_at", order_dir: "DESC")

# History
history = client.kpis.history("NET_MARGIN", "Acme Corp", limit: 50)
```

### Analytics — `client.analytics`

```ruby
insights  = client.analytics.revenue_insights(start_date: "2025-01-01", end_date: "2025-12-31", region: "southeast")
forecast  = client.analytics.forecast_revenue(organization_name: "Acme Corp", months_ahead: 6, include_external_factors: true)
mix       = client.analytics.optimize_product_mix(organization_name: "Acme Corp")
expansion = client.analytics.expansion_opportunities
```

### Dashboards — `client.dashboards`

```ruby
# Create a global template
template = client.dashboards.create_template(name: "Executive Overview", description: "C-level KPI dashboard")

# Create an organization dashboard from the template
dashboard = client.dashboards.create(name: "Q4 Executive Dashboard", organization_name: "Acme Corp",
                                      template_id: template["id"])

# Add a widget
widget = client.dashboards.add_widget(
  dashboard["slug"],
  title: "Revenue Trend",
  type:  "line_chart",
  config: { metric: "REVENUE_GROWTH", period: "12m" }
)
```

### Database Connections — `client.connections`

```ruby
# Register
client.connections.register(
  organization_name: "Acme Corp",
  connection_name:   "prod-db",
  host:              "db.example.com",
  port:              5432,
  database_name:     "analytics",
  username:          "reader",
  password:          "s3cr3t",
  db_type:           "POSTGRES",
  ssl_mode:          "require"
)

# Execute a query
result = client.connections.execute_query(
  "prod-db",
  organization_name:  "Acme Corp",
  query:              "SELECT product, SUM(revenue) FROM sales GROUP BY product LIMIT 10",
  use_cache:          true,
  cache_ttl_seconds:  300
)
```

### Reports — `client.reports`

```ruby
# Create a report run
run = client.reports.create_run(template_name: "monthly-financial", organization_name: "Acme Corp")

# Advance through lifecycle stages
client.reports.transition_run(run["created_at"], target_stage: "in_review")

# Approve review
client.reports.approve_review(run["id"], approved_by: "cfo@acme.com")

# Generate AI narrative
narrative = client.reports.generate_narrative(run_id: run["id"], organization_name: "Acme Corp", language: "en")

# Schedule recurring reports
schedule = client.reports.create_schedule(
  name:          "monthly-close",
  template_name: "monthly-financial",
  cron_expr:     "0 6 1 * *"
)
```

### Exports — `client.exports`

```ruby
# Excel
client.exports.export_excel(run_id, organization_name: "Acme Corp")
excel_url = client.exports.download_excel_url(run_id)

# CSV
client.exports.export_csv(created_at, organization_name: "Acme Corp")

# Brand-aware PDF
client.exports.render_pdf(run_id, organization_name: "Acme Corp", brand_name: "acme-brand")
pdf_url = client.exports.download_pdf_url(run_id)
```

### Revenue Reports — `client.revenue`

```ruby
exec_report = client.revenue.executive_report
regional    = client.revenue.regional_report("southeast")
bu_report   = client.revenue.business_unit_report("retail")
ts          = client.revenue.time_series(organization_name: "Acme Corp", start_date: "2025-01-01", end_date: "2025-12-31")
```

### Gross Margin — `client.gross_margin`

```ruby
overall  = client.gross_margin.overall
by_prod  = client.gross_margin.by_product
by_tier  = client.gross_margin.by_customer_tier
forecast = client.gross_margin.forecast
```

### Sales AI — `client.sales`

```ruby
# Natural language question
answer = client.sales.ask(question: "What are our top 3 revenue drivers this quarter?",
                          organization_name: "Acme Corp")

# Trend prediction
trend = client.sales.predict_trend(organization_name: "Acme Corp", months_ahead: 3, region: "southeast")
```

### Machine Learning — `client.ml`

```ruby
# Train
client.ml.train_linear_regression(
  features: [[1.0, 2.0], [3.0, 4.0]],
  labels:   [10.0, 20.0]
)

# Predict
prediction = client.ml.predict_linear_regression(features: [5.0, 6.0])

# Batch predict
batch = client.ml.batch_predict_linear_regression(inputs: [[1.0, 2.0], [3.0, 4.0]])
```

### Accounting — `client.accounting`

```ruby
# Create a tax workflow template
template = client.accounting.create_template(
  name:      "ICMS Monthly",
  category:  "tax",
  structure: { steps: %w[collect calculate file] }
)

# Instantiate a workflow for a fiscal year
workflow = client.accounting.create_workflow_from_template(
  template_name:     "ICMS Monthly",
  template_category: "tax",
  fiscal_year:       2025
)

# Compliance calendar
calendar = client.accounting.compliance_calendar("2025")
```

### AI Analysis — `client.ai`

Pure statistical analysis and RAG — no external LLM calls.

```ruby
# Customer intelligence
at_risk  = client.ai.at_risk_customers
segments = client.ai.customer_segments

# Financial analysis
cogs  = client.ai.cogs_breakdown
leaks = client.ai.margin_leaks

# KPI intelligence
devs = client.ai.kpi_deviations
corr = client.ai.correlate_kpis

# Product portfolio
bcg   = client.ai.bcg_matrix
under = client.ai.underperforming_products

# Organization health
score = client.ai.organization_health_score

# Automotive (fleet management)
fleet   = client.ai.fleet_utilization
overdue = client.ai.overdue_rentals
```

### MCP Orchestration — `client.mcp`

```ruby
# Full analysis across all dimensions
result = client.mcp.full_analysis(
  organization_name: "Acme Corp",
  start_date:        "2025-01-01",
  end_date:          "2025-12-31",
  max_skills:        6
)

# Route a natural language query
route = client.mcp.route_query(query: "which KPIs are below target this quarter?", top_k: 5)

# Execute a high-level goal
goal = client.mcp.execute_goal(organization_name: "Acme Corp", goal: "analyze_kpis")

# Generate AI narrative
narrative = client.mcp.generate_narrative(organization_name: "Acme Corp", language: "en")
```

### Real-time Streaming — `client.stream`

Each streaming method accepts a block. The connection stays open until the block raises `StopIteration` or returns normally. Use `raise StopIteration` to stop early.

```ruby
# Live KPI feed — take first 10 events
count = 0
client.stream.kpis do |event|
  puts "[#{event.event}] #{event.data}"
  count += 1
  raise StopIteration if count >= 10
end

# Anomaly monitoring for a specific organization
client.stream.anomalies_by_org("Acme Corp") do |event|
  warn "ANOMALY: #{event.data}"
end

# Stream a specific KPI
client.stream.kpi_by_code("REVENUE_GROWTH") do |event|
  puts event.data
end

# Aggregation pipeline
client.stream.create_pipeline(name: "revenue-agg", organization_name: "Acme Corp")
client.stream.stream_pipeline("revenue-agg") { |e| puts e.data }
client.stream.stop_pipeline("revenue-agg")

# Real-time report generation
client.stream.generate_report(template_name: "monthly-financial", organization_name: "Acme Corp")
client.stream.stream_report("my-job-name") { |e| puts e.data }
```

The `SseEvent` struct has three fields: `event` (event name), `data` (payload string), and `id` (event ID).

### Organizations — `client.organizations`

```ruby
brand = client.organizations.create_brand_config(
  organization_name: "Acme Corp",
  primary_color:     "#0056b3",
  logo_url:          "https://cdn.acme.com/logo.svg"
)

client.organizations.update_brand_config("Acme Corp", primary_color: "#003d8c")
```

## Error Handling

| Exception                  | When raised                                     |
|----------------------------|-------------------------------------------------|
| `Fastbi::ConfigurationError` | Missing `client_id` or `secret` at startup    |
| `Fastbi::ApiError`          | HTTP 4xx / 5xx responses from the API          |
| `Fastbi::AuthenticationError` | HTTP 401 responses (subclass of `ApiError`) |
| `Fastbi::NetworkError`      | Connection failures, timeouts, parse errors    |

```ruby
begin
  kpi = client.kpis.get("UNKNOWN", "Acme Corp")
rescue Fastbi::ApiError => e
  puts "HTTP #{e.status}: #{e.body}"
rescue Fastbi::NetworkError => e
  puts "Network error: #{e.message}"
end
```

## Examples

All examples read credentials from environment variables:

```bash
export FASTBI_BASE_URL=http://localhost:3050/api/v1
export FASTBI_CLIENT_ID=your_client
export FASTBI_SECRET=your_secret
```

| File                               | What it covers                                                                      |
|------------------------------------|-------------------------------------------------------------------------------------|
| `examples/kpi_lifecycle.rb`        | Full KPI lifecycle: create → read → update → list with filters → history → delete   |
| `examples/report_pipeline.rb`      | Report run lifecycle: create → stage transitions → review → narrative → export → schedule |
| `examples/streaming.rb`            | SSE streams: live KPI feed, anomaly alerts, aggregation pipeline                    |
| `examples/mcp_analytics.rb`        | MCP orchestration: query routing, full analysis, anomaly detection, narrative        |
| `examples/ai_intelligence.rb`      | All AI analysis endpoints: customers, financial, KPIs, products, automotive          |
| `examples/accounting_workflow.rb`  | Accounting templates → fiscal year workflows → compliance calendar                   |
| `examples/database_connections.rb` | Register connections, execute queries, discover schema, manage saved queries          |
| `examples/ml_regression.rb`        | Train linear regression → inspect model → single and batch predictions               |

Run any example:

```bash
ruby examples/kpi_lifecycle.rb
```

## Thread Safety

`Fastbi::Client` is fully thread-safe and should be created once and shared. Token refresh is protected by a `Mutex` to prevent concurrent refresh storms. All service objects are memoized on the client instance.

## Testing

```bash
bundle install
bundle exec rspec
```

## Roadmap

- [ ] OAuth 2.0 client credentials flow
- [ ] Automatic retry with exponential back-off
- [ ] Request/response logging hooks
- [ ] Typed response objects (currently raw `Hash`)
- [ ] Reactive SSE adapter (compatible with EventMachine / Async)

## License

Apache 2.0 — see [LICENSE](LICENSE).
