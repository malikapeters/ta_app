class Sku < ApplicationRecord
  belongs_to :product
  belongs_to :distributor

  # 1 pallet = 4800 units, used in order calculations
  UNITS_PER_PALLET = 4800

  validates :price_per_unit, presence: true, numericality: { greater_than: 0 }

  # prevent duplicate skus for same product/distributor combination
  validates :product_id, uniqueness: {
    scope: :distributor_id,
    message: "already has a SKU for this distributor"
  }

  def price_per_pallet
    price_per_unit * UNITS_PER_PALLET
  end
end
