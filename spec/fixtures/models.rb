require 'sqlite3'

ActiveRecord::Base.establish_connection(adapter: "sqlite3", database: ':memory:')
ActiveRecord::Schema.define do
  create_table :todos, force: true do |t|
    t.string :task
    t.boolean :completed
  end

  create_table :changes, force: true do |t|
    t.string :table
    t.string :primary_key
    t.datetime :committed_at
    t.string :operation
    t.json :before
    t.json :after
    t.json :context
  end
end

class PgStackChange < ActiveRecord::Base
  include PgStack::ChangeQueryHelpers
  self.table_name = 'changes'
end

class Todo < ActiveRecord::Base
  include PgStack::RecordQueryHelpers
  pgstack_change_class 'PgStackChange'
end
