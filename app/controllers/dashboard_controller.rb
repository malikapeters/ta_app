class DashboardController < ApplicationController
  before_action :require_login
  before_action :require_distributor_user
  def index
    @myorders_count = current_user.distributor.orders.count
    @myskus_count = current_user.distributor.skus.count
  end
end

# class Admin::DashboardController < Admin::BaseController
#   def index
#     # load summary counts for the dashboard cards
#     @distributor_count = Distributor.count
#     @product_count = Product.count
#     @sku_count = Sku.count
#     @order_count = Order.count
#   end
# end
