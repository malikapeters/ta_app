class Admin::DashboardController < Admin::BaseController
  def index
    # load summary counts for the dashboard cards
    @distributor_count = Distributor.count
    @product_count = Product.count
    @sku_count = Sku.count
    @order_count = Order.count
  end
end
