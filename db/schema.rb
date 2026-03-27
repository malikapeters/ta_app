# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

# automatically filled when making the database
ActiveRecord::Schema[8.0].define(version: 2026_03_26_193547) do
  create_table "distributors", force: :cascade do |t|
    t.string "company"
    t.string "address"
    t.string "country"
    t.string "currency"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "order_line_items", force: :cascade do |t|
    t.integer "order_id"
    t.integer "SKU_id"
    t.integer "quantity"
    t.decimal "price_per_unit"
    t.decimal "total"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "orders", force: :cascade do |t|
    t.string "order_no"
    t.integer "distributor_id"
    t.date "delivery"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "products", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "skus", force: :cascade do |t|
    t.string "name"
    t.integer "product_id"
    t.integer "distributor_id"
    t.decimal "price_per_unit"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id", "distributor_id"], name: "index_skus_on_product_id_and_distributor_id", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "username"
    t.string "password"
    t.string "role"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "distributor_id"
  end
end
