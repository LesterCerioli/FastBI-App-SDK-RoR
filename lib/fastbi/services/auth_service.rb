module Fastbi
  module Services
    class AuthService < BaseService
      def generate_token(client_id, secret)
        @conn.post("/auth/token", client_id: client_id, secret: secret)
      end

      def validate_token(token)
        @conn.post("/auth/validate", token: token)
      end
    end
  end
end
