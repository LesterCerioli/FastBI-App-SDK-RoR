module Fastbi
  class Railtie < Rails::Railtie
    config.fastbi = ActiveSupport::OrderedOptions.new

    initializer "fastbi.configure" do |app|
      cfg = app.config.fastbi

      if cfg.client_id.present? && cfg.secret.present?
        fastbi_config = Fastbi::Config.new(
          base_url:     cfg.base_url || Fastbi::Config::DEFAULT_BASE_URL,
          client_id:    cfg.client_id,
          secret:       cfg.secret,
          timeout:      (cfg.timeout || Fastbi::Config::DEFAULT_TIMEOUT).to_i,
          open_timeout: (cfg.open_timeout || 10).to_i
        )

        Rails.application.config.fastbi_client = Fastbi::Client.new(fastbi_config)
      end
    end
  end
end
