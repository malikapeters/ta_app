class Sku < ApplicationRecord
  belongs_to :product
  belongs_to :distributor

  UNITS_PER_PALLET = 4800
end
