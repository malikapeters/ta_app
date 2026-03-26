class Order < ApplicationRecord
  belongs_to :distributor
  has_many :order_line_items
  has_many :skus, through: :order_line_items

  validates :order_no, presence: true, uniqueness: true
  validates :delivery, presence: true
  validate :delivery_date_must_be_future

  before_validation :generate_order_number, on: :create

  def total_cost
    order_line_items.sum(&:total)
  end

  private

  def generate_order_number
    self.order_no ||= "ORD-#{SecureRandom.hex(4).upcase}"
  end

  def delivery_date_must_be_future
    if delivery.present? && delivery <= Date.today
      errors.add(:delivery, "must be in the future")
    end
  end
end
