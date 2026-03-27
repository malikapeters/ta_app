# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


# Clear existing data first
OrderLineItem.destroy_all
Order.destroy_all
Sku.destroy_all
Product.destroy_all
User.destroy_all
Distributor.destroy_all

# admin user
User.create!(username: "admin", password: "password", role: "admin")

# distributors
sa = Distributor.create!(company: "SA Distributor", country: "South Africa", currency: "ZAR")
uk = Distributor.create!(company: "UK Distributor", country: "United Kingdom", currency: "GBP")

# distributor users
User.create!(username: "sa_user", password: "password", role: "distributor", distributor_id: sa.id)
User.create!(username: "uk_user", password: "password", role: "distributor", distributor_id: uk.id)

# droducts
p1 = Product.create!(name: "Bio-Oil Skincare Oil 60ml")
p2 = Product.create!(name: "Bio-Oil Skincare Oil 125ml")
p3 = Product.create!(name: "Bio-Oil Dry Skin Gel 200ml")

# SKUs
Sku.create!(name: p1.name, product: p1, distributor: sa, price_per_unit: 85.00)
Sku.create!(name: p2.name, product: p2, distributor: sa, price_per_unit: 150.00)
Sku.create!(name: p3.name, product: p3, distributor: sa, price_per_unit: 200.00)
Sku.create!(name: p1.name, product: p1, distributor: uk, price_per_unit: 6.50)
Sku.create!(name: p2.name, product: p2, distributor: uk, price_per_unit: 7.00)
Sku.create!(name: p3.name, product: p3, distributor: uk, price_per_unit: 9.00)
