require "net/http"
require "json"
require "mutex_m"

module Fastbi
  module Auth
    class TokenManager
      REFRESH_BEFORE_EXPIRY = 30

      def initialize(config)
        @config     = config
        @token      = nil
        @expires_at = nil
        @mutex      = Mutex.new
      end

      def token
        @mutex.synchronize { refresh_if_needed }
        @token
      end

      private

      def refresh_if_needed
        return if @token && !expiring_soon?

        response = post_token_request
        @token      = response.fetch("token")
        @expires_at = Time.parse(response.fetch("expires_at"))
      end

      def expiring_soon?
        @expires_at.nil? || Time.now >= @expires_at - REFRESH_BEFORE_EXPIRY
      end

      def post_token_request
        uri  = URI("#{@config.base_url}/auth/token")
        http = Net::HTTP.new(uri.host, uri.port)
        http.use_ssl        = uri.scheme == "https"
        http.open_timeout   = @config.open_timeout
        http.read_timeout   = @config.timeout

        request      = Net::HTTP::Post.new(uri.path, "Content-Type" => "application/json")
        request.body = JSON.generate(client_id: @config.client_id, secret: @config.secret)

        res = http.request(request)
        raise AuthenticationError.new(res.code.to_i, res.body) unless res.is_a?(Net::HTTPSuccess)

        JSON.parse(res.body)
      rescue AuthenticationError
        raise
      rescue => e
        raise NetworkError, "Token request failed: #{e.message}"
      end
    end
  end
end
