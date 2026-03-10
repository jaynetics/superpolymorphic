require "active_record"
require "active_support"

require_relative "superpolymorphic/version"
require_relative "superpolymorphic/cast_node"
require_relative "superpolymorphic/type_resolver"
require_relative "superpolymorphic/patches/arel_visitor"
require_relative "superpolymorphic/patches/join_scope"
require_relative "superpolymorphic/patches/association_scope"

if defined?(Rails::Railtie)
  require_relative "superpolymorphic/railtie"
end

module Superpolymorphic
  def self.apply_patches!
    ActiveRecord::Reflection::AbstractReflection.prepend(
      Patches::JoinScope
    )
    ActiveRecord::Associations::AssociationScope.prepend(
      Patches::AssociationScopePatch
    )
    Arel::Visitors::ToSql.prepend(
      Patches::ArelVisitor
    )
  end
end
