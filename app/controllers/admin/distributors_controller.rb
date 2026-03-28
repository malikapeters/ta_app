class Admin::DistributorsController < Admin::BaseController
  before_action :set_distributor, only: [ :edit, :update, :destroy ]

  def index
    @distributors = Distributor.all
  end

  def new
    @distributor = Distributor.new
  end

  def create
    @distributor = Distributor.new(distributor_params)

    if @distributor.save
      username = "#{@distributor.country.downcase.gsub(' ', ' ')}_user"

      User.create!(
        username: username,
        password: "password",
        role: "distributor",
        distributor_id: @distributor.id
      )
      redirect_to admin_distributors_path, notice: "Distributor created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @distributor.update(distributor_params)
      redirect_to admin_distributors_path, notice: "Distributor updated successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @distributor.users.destroy_all

    @distributor.destroy
    redirect_to admin_distributors_path, notice: "Distributor deleted"
  end

  private

  def set_distributor
    @distributor = Distributor.find(params[:id])
  end

  def distributor_params
    params.require(:distributor).permit(:company, :address, :country, :currency)
  end
end
