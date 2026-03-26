class Admin::DistributorsController < Admin::BaseController
  def index
    @distributors = Distributor.all
  end

  def new
    @distributor = Distributor.new
  end

  def create
    @distributor = Distributor.new(distributor_params)
    if @distributor.save
      redirect_to admin_distributors_path, notice: "Distributor created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @distributor = Distributor.find(params[:id])
  end

  def update
    @distributor = Distributor.find(params[:id])
    if @distributor.update(distributor_params)
      redirect_to admin_distributors_path, notice: "Distributor updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @distributor = Distributor.find(params[:id])
    @distributor.destroy
    redirect_to admin_distributors_path, notice: "Distributor deleted"
  end

  private

  def distributor_params
    params.require(:distributor).permit(:company, :address, :country, :currency)
  end
end
