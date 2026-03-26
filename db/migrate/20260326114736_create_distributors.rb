class CreateDistributors < ActiveRecord::Migration[8.0]
  def change
    create_table :distributors do |t|
      t.string :company, null: false
      t.string :address
      t.string :country
      t.string :currency

      t.timestamps
    end
  end
end
