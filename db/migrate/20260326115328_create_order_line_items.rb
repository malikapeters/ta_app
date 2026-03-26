class CreateOrderLineItems < ActiveRecord::Migration[8.0]
  def change
    create_table :order_line_items do |t|
      t.integer :order_id, null: false
      t.integer :sku_id, null: false
      t.integer :quantity, null: false
      t.decimal :price_per_unit, precision: 10, scale: 2
      t.decimal :total, precision: 10, scale: 2

      t.timestamps
    end
  end
end
