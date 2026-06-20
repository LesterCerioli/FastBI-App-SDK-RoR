module Fastbi
  class Error < StandardError; end

  class ConfigurationError < Error; end

  class ApiError < Error
    attr_reader :status, :body

    def initialize(status, body)
      @status = status
      @body   = body
      super("FastBI API error #{status}: #{body}")
    end
  end

  class AuthenticationError < ApiError; end

  class NetworkError < Error; end
end
