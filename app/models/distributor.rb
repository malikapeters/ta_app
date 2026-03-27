class Distributor < ApplicationRecord
  has_many :users
  has_many :skus
  has_many :orders

  # get all products available to this distributor through skus
  has_many :products, through: :skus
end
