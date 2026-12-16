# frozen_string_literal: true

require_relative "lib/defra_ruby/padlock/version"

Gem::Specification.new do |spec|
  spec.name = "defra_ruby_padlock"
  spec.version = DefraRuby::Padlock::VERSION
  spec.authors = ["Defra"]
  spec.email = ["leonid.brujev@defra.gov.uk"]
  spec.license = "OGL-UK-3.0"

  spec.summary = "Ruby client for the Storm Padlock API"
  spec.description = "Ruby client for the Storm Padlock API, which takes card details during a Storm call " \
                     "and submits them to GOV.UK Pay for a MOTO payment"
  spec.homepage = "https://github.com/DEFRA/defra-ruby-padlock"
  spec.required_ruby_version = ">= 3.2"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "https://github.com/DEFRA/defra-ruby-padlock/blob/main/CHANGELOG.md"

  # REST client
  spec.add_dependency "rest-client", "~> 2.1"

  spec.require_paths = ["lib"]

  spec.files = Dir["lib/**/*", "CHANGELOG.md", "LICENSE", "README.md"]
  spec.metadata["rubygems_mfa_required"] = "true"
end
