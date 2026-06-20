module Fastbi
  module Services
    class MlService < BaseService
      def train_linear_regression(features:, labels:)
        @conn.post("/ml/linear-regression/train", features: features, labels: labels)
      end

      def predict_linear_regression(features:)
        @conn.post("/ml/linear-regression/predict", features: features)
      end

      def batch_predict_linear_regression(inputs:)
        @conn.post("/ml/linear-regression/batch-predict", inputs: inputs)
      end

      def model_info
        @conn.get("/ml/linear-regression/info")
      end

      def health
        @conn.get("/ml/linear-regression/health")
      end
    end
  end
end
