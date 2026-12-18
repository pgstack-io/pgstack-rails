# frozen_string_literal: true

require 'active_support/concern'

module PgStack::RecordQueryHelpers
  extend ActiveSupport::Concern

  class_methods do
    # Setter
    def pgstack_change_class(pgstack_change_class_name)
      @@pgstack_change_class_name = pgstack_change_class_name
    end


    # Getter
    def __pgstack_change_class
      raise "Please set the change class name with `pgstack_change_class 'PgstackChange'`" if !@@pgstack_change_class_name
      @@__pgstack_change_class ||= @@pgstack_change_class_name.constantize
    end
  end

  def pgstack_changes
    self.class.__pgstack_change_class.where(table: self.class.table_name, primary_key: attributes[self.class.primary_key])
  end
end
