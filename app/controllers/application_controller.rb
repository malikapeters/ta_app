class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?

  def current_user
    # cache the current user so we dont hit the db on every call
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def logged_in?
    !!current_user
  end

  def require_login
    unless logged_in?
      redirect_to login_path, alert: "Please log in to continue"
    end
  end

  def require_admin
    unless current_user&.admin?
      redirect_to orders_path, alert: "You are not authorized to view this page"
    end
  end

  def require_distributor_user
    if current_user&.admin?
      redirect_to admin_dashboard_path, alert: "Admins cannot place orders"
    end
  end
end
