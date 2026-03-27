class Admin::BaseController < ApplicationController
  # all admin controllers require login and admin role
  before_action :require_login
  before_action :require_admin
end
