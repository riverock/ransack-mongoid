
lib = File.expand_path("../lib", __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require "ransack/mongoid/version"

Gem::Specification.new do |spec|
  spec.name          = "ransack-mongoid"
  spec.version       = Ransack::Mongoid::VERSION
  spec.authors     = ["Ernie Miller", "Ryan Bigg", "Jon Atack", "Sean Carroll", "JD Guzman", "Nic Boie"]
  spec.email       = ["ernie@erniemiller.org", "radarlistener@gmail.com", "jonnyatack@gmail.com", "sfcarroll@gmail.com", "jdguzman@mac.com", "boie0025@gmail.com"]
  spec.homepage    = "https://github.com/riverock/ransack-mongoid"

  spec.summary       = %q{Object-based searching for Mongoid.}
  spec.description   = %q{Ransack is the successor to the MetaSearch gem. It improves and expands upon MetaSearch's functionality, but does not have a 100%-compatible API. This is the gem with Mongoid support}
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.1"

  spec.metadata["source_code_uri"] = spec.homepage

  spec.files         = Dir.glob("lib/**/*") + %w[LICENSE.txt README.md CHANGELOG.md]
  spec.require_paths = ["lib"]

  spec.add_dependency "ransack", ">= 4.0", "< 5"
  spec.add_dependency "mongoid", ">= 7.0", "< 10"

  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency 'rspec', '~> 3'
  spec.add_development_dependency 'machinist', '~> 1.0.6'
  spec.add_development_dependency 'faker', '~> 3.2.0'
end
