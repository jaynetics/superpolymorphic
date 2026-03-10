require_relative "lib/superpolymorphic/version"

Gem::Specification.new do |spec|
  spec.name          = "superpolymorphic"
  spec.version       = Superpolymorphic::VERSION
  spec.authors       = ["Janosch"]
  spec.summary       = "Automatic CAST for polymorphic joins with mismatched column types"
  spec.description   = "Patches ActiveRecord so that polymorphic joins automatically CAST " \
                        "primary keys to TEXT when the foreign key column is a string/text type, " \
                        "preventing type mismatch errors in PostgreSQL."
  spec.license       = "MIT"

  spec.required_ruby_version = ">= 3.2"

  spec.files = Dir["lib/**/*", "LICENSE.txt"]
  spec.require_paths = ["lib"]

  spec.add_dependency "activerecord",  ">= 8.0", "< 8.2"
  spec.add_dependency "activesupport", ">= 8.0", "< 8.2"
end
