class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders do |t|
      t.string :order_no, null: false
      t.references :distributor, null: false, foreign_key: true
      t.date :delivery, null: false

      t.timestamps
    end
    add_index :orders, :order_no, unique: true
  end
end
