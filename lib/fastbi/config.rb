module Fastbi
  class Config
    DEFAULT_BASE_URL = "http://localhost:3050/api/v1"
    DEFAULT_TIMEOUT  = 30

    attr_accessor :base_url, :client_id, :secret, :timeout, :open_timeout

    def initialize(base_url: DEFAULT_BASE_URL, client_id:, secret:, timeout: DEFAULT_TIMEOUT, open_timeout: 10)
      @base_url     = base_url.chomp("/")
      @client_id    = client_id
      @secret       = secret
      @timeout      = timeout
      @open_timeout = open_timeout

      validate!
    end

    private

    def validate!
      raise ConfigurationError, "client_id is required" if @client_id.nil? || @client_id.empty?
      raise ConfigurationError, "secret is required"    if @secret.nil?    || @secret.empty?
    end
  end
end
