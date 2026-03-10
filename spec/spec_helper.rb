require "active_record"
require "superpolymorphic"

ActiveRecord::Base.establish_connection(
  adapter: "sqlite3",
  database: ":memory:"
)

ActiveRecord::Base.logger = nil

require_relative "support/schema"
require_relative "support/models"

Superpolymorphic.apply_patches!

RSpec.configure do |config|
  config.around(:each) do |example|
    ActiveRecord::Base.transaction do
      example.run
      raise ActiveRecord::Rollback
    end
  end
end
