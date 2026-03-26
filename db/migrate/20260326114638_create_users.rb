class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :username, null: false
      t.string :password, null: false
      t.string :role, null: false
      t.integer :distributor_id

      t.timestamps
    end
    add_index :users, :username, unique: true
  end
end
