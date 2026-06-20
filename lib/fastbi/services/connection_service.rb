module Fastbi
  module Services
    class ConnectionService < BaseService
      def register(organization_name:, connection_name:, host:, port:, database_name:,
                   username:, password:, db_type:, ssl_mode: nil, **opts)
        payload = {
          organization_name: organization_name,
          connection_name: connection_name,
          host: host, port: port,
          database_name: database_name,
          username: username, password: password,
          db_type: db_type, ssl_mode: ssl_mode
        }.merge(opts).compact
        @conn.post("/connections", payload)
      end

      def list
        @conn.get("/connections")
      end

      def delete(connection_name)
        @conn.delete("/connections/#{connection_name}")
      end

      def test(connection_name)
        @conn.post("/connections/#{connection_name}/test")
      end

      def execute_query(connection_name, organization_name:, query:, use_cache: false, cache_ttl_seconds: nil)
        payload = {
          organization_name: organization_name,
          query: query,
          use_cache: use_cache,
          cache_ttl_seconds: cache_ttl_seconds
        }.compact
        @conn.post("/connections/#{connection_name}/query", payload)
      end

      def validate_query(connection_name, organization_name:, query:)
        @conn.post("/connections/#{connection_name}/query/validate",
                   organization_name: organization_name, query: query)
      end

      def estimate_row_count(connection_name, organization_name:, query:)
        @conn.post("/connections/#{connection_name}/query/estimate",
                   organization_name: organization_name, query: query)
      end

      def execute_batch(queries)
        @conn.post("/connections/query/batch", queries: queries)
      end

      def list_tables(connection_name)
        @conn.get("/connections/#{connection_name}/tables")
      end

      def table_schema(connection_name, table)
        @conn.get("/connections/#{connection_name}/tables/#{table}/schema")
      end

      def stats
        @conn.get("/connections/stats")
      end

      def cache_stats
        @conn.get("/connections/cache/stats")
      end

      def clear_cache
        @conn.delete("/connections/cache")
      end

      # Saved queries

      def save_query(name:, query:, **opts)
        @conn.post("/connections/saved-queries", { name: name, query: query }.merge(opts).compact)
      end

      def saved_queries
        @conn.get("/connections/saved-queries")
      end

      def update_saved_query(name, **attrs)
        @conn.put("/connections/saved-queries/#{name}", attrs.compact)
      end

      def delete_saved_query(name)
        @conn.delete("/connections/saved-queries/#{name}")
      end
    end
  end
end
