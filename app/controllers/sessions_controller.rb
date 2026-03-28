class SessionsController < ApplicationController
  def new
    # redirect if already logged in
    redirect_to root_after_login if logged_in?
  end

  def create
    user = User.find_by(username: params[:username])

    # check user exists and password matches
    if user && user.password == params[:password]
      session[:user_id] = user.id
      redirect_to root_after_login, notice: "Logged in successfully"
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

  # send admins & distributors to respective dashboards
  def root_after_login
    current_user.admin? ? admin_dashboard_path : dashboard_index_path
  end
end
