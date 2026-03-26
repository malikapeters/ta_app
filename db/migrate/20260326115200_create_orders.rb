class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders do |t|
      t.string :order_no
      t.integer :distributor_id
      t.date :delivery

      t.timestamps
    end
  end
end
