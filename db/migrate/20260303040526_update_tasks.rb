class UpdateTasks < ActiveRecord::Migration[8.1]
  def change
    add_column :tasks, :status, :integer
    add_column :tasks, :priority, :integer
    add_column :tasks, :due_on, :date
  end
end
