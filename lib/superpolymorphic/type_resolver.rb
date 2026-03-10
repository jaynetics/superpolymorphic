module Superpolymorphic
  module TypeResolver
    INTEGER_FAMILY = %i[integer bigint].freeze

    module_function

    def column_type(klass, column_name)
      column = klass.columns_hash[column_name.to_s]
      return :other unless column

      normalize_type(column)
    end

    def types_compatible?(type_a, type_b)
      return true if type_a == type_b
      return true if INTEGER_FAMILY.include?(type_a) && INTEGER_FAMILY.include?(type_b)

      false
    end

    def normalize_type(column)
      case column.sql_type.downcase
      when /\Abigint/, /\Abigserial/
        :bigint
      when /\Aint/, /\Aserial/
        :integer
      when /\Auuid/
        :uuid
      when /\Acharacter varying/, /\Avarchar/, /\Atext/, /\Astring/
        :string
      else
        case column.type
        when :integer
          sql_type = column.sql_type.downcase
          if sql_type.include?("bigint")
            :bigint
          else
            :integer
          end
        when :string, :text
          :string
        else
          :other
        end
      end
    end
  end
end
