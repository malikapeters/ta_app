class Admin::SkusController < Admin::BaseController
  before_action :set_sku, only: [ :edit, :update, :destroy ]
  before_action :load_form_data, only: [ :new, :edit, :create, :update ]

  def index
    # NOTE: using includes to avoid N+1 queries on product and distributor names
    @skus = Sku.includes(:product, :distributor).all
  end

  def new
    @sku = Sku.new
  end

  def create
    @sku = Sku.new(sku_params)

    if @sku.save
      redirect_to admin_skus_path, notice: "SKU created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @sku.update(sku_params)
      redirect_to admin_skus_path, notice: "SKU updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @sku.destroy
    redirect_to admin_skus_path, notice: "SKU deleted"
  end

  private

  def set_sku
    @sku = Sku.find(params[:id])
  end

  # load products and distributors for the form dropdowns
  def load_form_data
    @products = Product.all
    @distributors = Distributor.all
  end

  def sku_params
    params.require(:sku).permit(:product_id, :distributor_id, :price_per_unit)
  end
end
