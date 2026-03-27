class AddUniqueIndexToSkus < ActiveRecord::Migration[8.0]
  def change
    add_index :skus, [ :product_id, :distributor_id ], unique: true
  end
end
