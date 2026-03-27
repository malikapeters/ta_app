class OrderLineItem < ApplicationRecord
  belongs_to :order
  belongs_to :sku

  UNITS_PER_PALLET = 4800

  validates :quantity, numericality: { greater_than: 0, only_integer: true }

  def total_units
    quantity * UNITS_PER_PALLET
  end

  def line_total
    total_units * sku.price_per_unit
  end
end
