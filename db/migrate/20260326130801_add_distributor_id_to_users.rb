class AddDistributorIdToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :distributor_id, :integer
  end
end
