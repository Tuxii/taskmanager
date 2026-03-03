class MakeTaggingPolymorphic < ActiveRecord::Migration[8.1]
  def change
    remove_column :taggings, :task_id, :integer
    add_reference :taggings, :taggable, polymorphic: true, null: false
  end
end
