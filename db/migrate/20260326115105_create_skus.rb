class CreateSkus < ActiveRecord::Migration[8.0]
  def change
    create_table :skus do |t|
      t.string :name
      t.integer :product_id
      t.integer :distributor_id
      t.decimal :price_per_unit

      t.timestamps
    end
  end
end
