module Superpolymorphic
  module Patches
    module ArelVisitor
      private

      def visit_Superpolymorphic_CastNode(o, collector)
        collector << "CAST("
        visit(o.expr, collector)
        collector << " AS #{o.cast_type})"
      end
    end
  end
end
