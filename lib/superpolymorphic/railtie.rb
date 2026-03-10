module Superpolymorphic
  class Railtie < Rails::Railtie
    initializer "superpolymorphic.patches" do
      ActiveSupport.on_load(:active_record) do
        ActiveRecord::Reflection::AbstractReflection.prepend(
          Superpolymorphic::Patches::JoinScope
        )
        ActiveRecord::Associations::AssociationScope.prepend(
          Superpolymorphic::Patches::AssociationScopePatch
        )
        Arel::Visitors::ToSql.prepend(
          Superpolymorphic::Patches::ArelVisitor
        )
      end
    end
  end
end
