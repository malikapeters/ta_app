class CreateSkus < ActiveRecord::Migration[8.0]
  def change
    create_table :skus do |t|
      t.string :name
      t.references :product, null: false, foreign_key: true
      t.references :distributor, null: false, foreign_key: true
      t.decimal :price_per_unit, null: false, precision: 10, scale: 2

      t.timestamps
    end
  end
end
