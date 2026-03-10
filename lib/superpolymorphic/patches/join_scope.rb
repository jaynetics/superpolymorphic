module Superpolymorphic
  module Patches
    module JoinScope
      def join_scope(table, foreign_table, foreign_klass)
        predicate_builder = klass.predicate_builder.with(ActiveRecord::TableMetadata.new(klass, table))
        scope_chain_items = join_scopes(table, predicate_builder)
        klass_scope       = klass_join_scope(table, predicate_builder)

        if type
          klass_scope.where!(type => foreign_klass.polymorphic_name)
        end

        scope_chain_items.inject(klass_scope, &:merge!)

        primary_key_column_names = Array(join_primary_key)
        foreign_key_column_names = Array(join_foreign_key)

        primary_foreign_key_pairs = primary_key_column_names.zip(foreign_key_column_names)

        primary_foreign_key_pairs.each do |primary_key_column_name, foreign_key_column_name|
          pk_node = table[primary_key_column_name]
          fk_node = foreign_table[foreign_key_column_name]

          pk_type = TypeResolver.column_type(klass, primary_key_column_name)
          fk_type = TypeResolver.column_type(foreign_klass, foreign_key_column_name)

          unless TypeResolver.types_compatible?(pk_type, fk_type)
            pk_node = CastNode.new(pk_node, "TEXT")
          end

          klass_scope.where!(pk_node.eq(fk_node))
        end

        if klass.finder_needs_type_condition?
          klass_scope.where!(klass.send(:type_condition, table))
        end

        klass_scope
      end
    end
  end
end
