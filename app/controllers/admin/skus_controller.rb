class Admin::SkusController < Admin::BaseController
  def index
    @skus = Sku.all
  end

  def new
    @sku = Sku.new
    @products = Product.all
    @distributors = Distributor.all
  end

  def create
    @sku = Sku.new(sku_params)
    if @sku.save
      redirect_to admin_skus_path, notice: "SKU created successfully"
    else
      @products = Product.all
      @distributors = Distributor.all
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @sku = Sku.find(params[:id])
    @products = Product.all
    @distributors = Distributor.all
  end

  def update
    @sku = Sku.find(params[:id])
    if @sku.update(sku_params)
      redirect_to admin_skus_path, notice: "SKU updated successfully"
    else
      @products = Product.all
      @distributors = Distributor.all
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @sku = Sku.find(params[:id])
    @sku.destroy
    redirect_to admin_skus_path, notice: "SKU deleted"
  end

  private

  def sku_params
    params.require(:sku).permit(:name, :product_id, :distributor_id, :price_per_unit)
  end
end
