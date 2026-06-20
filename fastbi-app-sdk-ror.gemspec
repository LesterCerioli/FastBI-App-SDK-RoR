require_relative "lib/fastbi/version"

Gem::Specification.new do |spec|
  spec.name          = "fastbi-app-sdk-ror"
  spec.version       = Fastbi::VERSION
  spec.authors       = ["FastBI Engineering"]
  spec.email         = ["support@fastbi.com"]

  spec.summary       = "Ruby SDK for the FastBI Business Intelligence API"
  spec.description   = "Integration SDK for FastBI — providing KPI management, AI analytics, " \
                       "MCP orchestration, real-time SSE streaming, and multi-format report export."
  spec.homepage      = "https://github.com/fastbi/fastbi-app-sdk-ror"
  spec.license       = "Apache-2.0"

  spec.required_ruby_version = ">= 4.0.5"

  spec.files         = Dir["lib/**/*", "LICENSE", "README.md"]
  spec.require_paths = ["lib"]

  spec.metadata = {
    "source_code_uri" => "https://github.com/fastbi/fastbi-app-sdk-ror",
    "changelog_uri"   => "https://github.com/fastbi/fastbi-app-sdk-ror/blob/main/CHANGELOG.md",
    "rubygems_mfa_required" => "true"
  }
end
