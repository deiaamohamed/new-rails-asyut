class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email
      t.date :DOB
      t.string :phone_number
      t.string :address

      t.timestamps
    end
  end
end
