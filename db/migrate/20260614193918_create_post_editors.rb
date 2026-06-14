class CreatePostEditors < ActiveRecord::Migration[8.1]
  def change
    create_table :post_editors do |t|
      t.integer :post_id
      t.integer :user_id

      t.timestamps
    end
    add_index :post_editors, :post_id
    add_index :post_editors, :user_id
  end
end
