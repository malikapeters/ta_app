class SessionsController < ApplicationController
  def new
    redirect_to root_after_login if logged_in?
  end

  def create
    user = User.find_by(username: params[:username])

    if user && user.password == params[:password]
      session[:user_id] = user.id
      redirect_to root_after_login
    else
      flash[:alert] = "Invalid username or password"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Logged out successfully"
  end

  private

  def root_after_login
    current_user.admin? ? admin_dashboard_path : orders_path
  end
end
