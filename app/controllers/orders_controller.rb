class OrdersController < ApplicationController
  before_action :require_login
  before_action :require_distributor_user

  def index
    # only show orders for the logged in distributor
    @orders = current_user.distributor.orders.order(created_at: :desc)
  end

  def new
    @order = Order.new
    # load skus with product to avoid N+1 queries in the view
    @skus = current_user.distributor.skus.includes(:product)

    # redirect early if distributor has no skus set up
    if @skus.empty?
      redirect_to orders_path, alert: "No products available. Please contact your administrator."
    end
  end

  def create
    @order = Order.new(order_params)
    @order.distributor = current_user.distributor

    # check params directly since line items dont exist yet at this point
    selected_skus = params[:skus].select { |sku_id, quantity| quantity.to_i > 0 }

    if selected_skus.empty?
      flash[:alert] = "Please select at least one product with a quantity greater than zero"
      @skus = current_user.distributor.skus.includes(:product)
      render :new, status: :unprocessable_entity
      return
    end

    if @order.save
      create_line_items
      redirect_to orders_path, notice: "Order #{@order.order_no} placed successfully"
    else
      @skus = current_user.distributor.skus.includes(:product)
      render :new, status: :unprocessable_entity
    end
  end

  def show
    # scope to distributor so they cant access other distributors orders
    @order = current_user.distributor.orders.find(params[:id])
  end

  private

  def order_params
    params.require(:order).permit(:delivery)
  end

  # loop through submitted skus and create a line item for each
  def create_line_items
    params[:skus].each do |sku_id, quantity|
      next if quantity.to_i <= 0

      sku = Sku.find(sku_id)

      @order.order_line_items.create(
        sku_id: sku_id,
        quantity: quantity.to_i,
        price_per_unit: sku.price_per_unit,
        total: quantity.to_i * Sku::UNITS_PER_PALLET * sku.price_per_unit
      )
    end
  end
end
