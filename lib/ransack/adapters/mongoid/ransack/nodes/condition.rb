module Ransack
  module Nodes
    class Condition

      def arel_predicate
        predicates = attributes.map do |attr|
          attr.attr.send(
            arel_predicate_for_attribute(attr),
            formatted_values_for_attribute(attr)
          )
        end

        if predicates.size > 1 && combinator == 'and'
          Arel::Nodes::Grouping.new(Arel::Nodes::And.new(predicates))
        else
          predicates.inject(&:or)
        end
      end

      # Ransack 4.1+ wraps values containing % in Arel::Nodes::Quoted, which is a SQL LIKE concern
      # and needs ActiveRecord. The Mongoid predicates escape values for regex instead.
      def formatted_values_for_attribute(attr)
        formatted = casted_values_for_attribute(attr).map do |val|
          val = attr.ransacker.formatter.call(val) if attr.ransacker && attr.ransacker.formatter
          predicate.format(val)
        end
        predicate.wants_array ? formatted : formatted.first
      end

    end # Condition
  end
end
