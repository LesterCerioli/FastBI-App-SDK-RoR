require_relative "fastbi/version"
require_relative "fastbi/error"
require_relative "fastbi/config"
require_relative "fastbi/client"

require_relative "fastbi/railtie" if defined?(Rails::Railtie)

module Fastbi
  class << self
    def configure
      yield config
    end

    def config
      @config ||= Config.new(
        client_id: ENV.fetch("FASTBI_CLIENT_ID", ""),
        secret:    ENV.fetch("FASTBI_SECRET", ""),
        base_url:  ENV.fetch("FASTBI_BASE_URL", Config::DEFAULT_BASE_URL)
      )
    end

    def client
      @client ||= Client.new(config)
    end
  end
end
