module Superpolymorphic
  module Patches
    module AssociationScopePatch
      private

      def next_chain_scope(scope, reflection, next_reflection)
        primary_key = Array(reflection.join_primary_key)
        foreign_key = Array(reflection.join_foreign_key)

        table = reflection.aliased_table
        foreign_table = next_reflection.aliased_table

        primary_key_foreign_key_pairs = primary_key.zip(foreign_key)
        constraints = primary_key_foreign_key_pairs.map do |join_primary_key, foreign_key_col|
          pk_node = table[join_primary_key]
          fk_node = foreign_table[foreign_key_col]

          pk_type = TypeResolver.column_type(reflection.klass, join_primary_key)
          fk_type = TypeResolver.column_type(next_reflection.klass, foreign_key_col)

          unless TypeResolver.types_compatible?(pk_type, fk_type)
            pk_node = CastNode.new(pk_node, "TEXT")
          end

          pk_node.eq(fk_node)
        end.inject(&:and)

        if reflection.type
          value = transform_value(next_reflection.klass.polymorphic_name)
          scope = apply_scope(scope, table, reflection.type, value)
        end

        scope.joins!(join(foreign_table, constraints))
      end
    end
  end
end
