module Fastbi
  module Services
    class BaseService
      def initialize(connection)
        @conn = connection
      end
    end
  end
end
