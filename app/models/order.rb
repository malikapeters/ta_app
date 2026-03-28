class Order < ApplicationRecord
  belongs_to :distributor
  has_many :order_line_items, dependent: :destroy
  has_many :skus, through: :order_line_items

  validates :order_no, presence: true, uniqueness: true
  validates :delivery, presence: true
  validate :delivery_must_be_in_future

  # auto generate order number before validation runs
  before_validation :generate_order_number, on: :create

  def total_cost
    total = 0
    order_line_items.each do |item|
      total += item.line_total
    end
    total
  end

  private

def generate_order_number
  last_order = Order.order(:id).last
  next_number = last_order ? last_order.id + 1 : 1

  # pad with zeros so it looks like ORD01, ORD02 etc
  self.order_no ||= "ORD#{next_number.to_s.rjust(2, '0')}"
end

  def delivery_must_be_in_future
    return unless delivery.present?

    if delivery <= Date.today
      errors.add(:delivery, "must be a future date")
    end
  end
end
