class SkusController < ApplicationController
  before_action :require_login
  before_action :require_distributor_user

  def index
    distributor = current_user.distributor
    # includes product to avoid extra db queries in the view
    @skus = distributor.skus.includes(:product)
    @distributor = distributor
  end
end
