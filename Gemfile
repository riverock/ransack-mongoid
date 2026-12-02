source "https://rubygems.org"

# Specify your gem's dependencies in ransack-mongoid.gemspec
gemspec

# CI picks the Mongoid version; see .github/workflows/tests.yml.
gem 'mongoid', "~> #{ENV.fetch('MONGOID_VERSION', '8.1')}.0"
