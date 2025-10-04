class AddDueAtAndTimePeriodToTodos < ActiveRecord::Migration[7.2]
  def change
    add_column :todos, :due_at, :datetime
    add_column :todos, :time_period, :integer, default: 0, null: false
  end
end
