class CreateOrderLineItems < ActiveRecord::Migration[8.0]
  def change
    create_table :order_line_items do |t|
      t.integer :order_id
      t.integer :SKU_id
      t.integer :quantity
      t.decimal :price_per_unit
      t.decimal :total

      t.timestamps
    end
  end
end
