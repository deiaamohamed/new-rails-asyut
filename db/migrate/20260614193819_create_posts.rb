class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :title
      t.text :content
      t.integer :creator_id

      t.timestamps
    end
    add_index :posts, :creator_id
  end
end
