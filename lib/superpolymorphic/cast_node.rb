module Superpolymorphic
  class CastNode < Arel::Nodes::Unary
    attr_reader :cast_type

    def initialize(expression, cast_type)
      super(expression)
      @cast_type = cast_type
    end

    def hash
      [self.class, expr, cast_type].hash
    end

    def eql?(other)
      other.is_a?(CastNode) &&
        expr == other.expr &&
        cast_type == other.cast_type
    end

    alias == eql?
  end
end
