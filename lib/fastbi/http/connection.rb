require "net/http"
require "json"
require "uri"

module Fastbi
  module Http
    class Connection
      SSE_IDLE_TIMEOUT = 0

      def initialize(config, token_manager)
        @config        = config
        @token_manager = token_manager
      end

      def get(path, params = {})
        uri = build_uri(path, params)
        request = Net::HTTP::Get.new(uri)
        execute(uri, request)
      end

      def post(path, body = {})
        uri     = build_uri(path)
        request = Net::HTTP::Post.new(uri, "Content-Type" => "application/json")
        request.body = JSON.generate(body)
        execute(uri, request)
      end

      def put(path, body = {})
        uri     = build_uri(path)
        request = Net::HTTP::Put.new(uri, "Content-Type" => "application/json")
        request.body = JSON.generate(body)
        execute(uri, request)
      end

      def delete(path, params = {})
        uri     = build_uri(path, params)
        request = Net::HTTP::Delete.new(uri)
        execute(uri, request)
      end

      # Yields SseEvent structs for each received SSE event.
      # The connection stays open until the block returns or the caller breaks.
      def stream_sse(path, params = {}, &block)
        uri  = build_uri(path, params)
        http = build_http(uri)

        request = Net::HTTP::Get.new(uri, "Accept" => "text/event-stream", "Cache-Control" => "no-cache")
        apply_auth_header(request)

        http.request(request) do |response|
          raise ApiError.new(response.code.to_i, response.body) unless response.is_a?(Net::HTTPSuccess)

          parse_sse_stream(response, &block)
        end
      rescue ApiError
        raise
      rescue => e
        raise NetworkError, "SSE stream error: #{e.message}"
      end

      private

      SseEvent = Struct.new(:event, :data, :id)

      def parse_sse_stream(response)
        event_name = nil
        data_lines = []
        event_id   = nil

        response.read_body do |chunk|
          chunk.each_line do |line|
            line = line.chomp

            if line.start_with?("event:")
              event_name = line[6..].strip
            elsif line.start_with?("data:")
              data_lines << line[5..].strip
            elsif line.start_with?("id:")
              event_id = line[3..].strip
            elsif line.empty? && !data_lines.empty?
              yield SseEvent.new(event_name || "message", data_lines.join("\n"), event_id)
              event_name = nil
              data_lines = []
              event_id   = nil
            end
          end
        end
      end

      def execute(uri, request)
        apply_auth_header(request)
        http = build_http(uri)

        res = http.request(request)
        raise_on_error(res)
        parse_response(res)
      rescue ApiError, NetworkError
        raise
      rescue => e
        raise NetworkError, "HTTP request failed: #{e.message}"
      end

      def build_uri(path, params = {})
        uri = URI("#{@config.base_url}#{path}")
        if params.any?
          uri.query = URI.encode_www_form(params.reject { |_, v| v.nil? })
        end
        uri
      end

      def build_http(uri)
        http              = Net::HTTP.new(uri.host, uri.port)
        http.use_ssl      = uri.scheme == "https"
        http.open_timeout = @config.open_timeout
        http.read_timeout = @config.timeout
        http
      end

      def apply_auth_header(request)
        request["Authorization"] = "Bearer #{@token_manager.token}"
      end

      def raise_on_error(response)
        return if response.is_a?(Net::HTTPSuccess)

        if response.code.to_i == 401
          raise AuthenticationError.new(response.code.to_i, response.body)
        else
          raise ApiError.new(response.code.to_i, response.body)
        end
      end

      def parse_response(response)
        return nil if response.body.nil? || response.body.empty?

        JSON.parse(response.body)
      rescue JSON::ParserError
        response.body
      end
    end
  end
end
