class User < ApplicationRecord
  belongs_to :distributor, optional: true

  def admin?
    role == "admin"
  end

  def distributor_user?
    role == "distributor"
  end
end
