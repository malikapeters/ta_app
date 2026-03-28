class RenameSkuIdInOrderLineItems < ActiveRecord::Migration[8.0]
  def change
    # rename the column from the original SKU_id to the correct sku_id
    rename_column :order_line_items, :SKU_id, :sku_id
  end
end
