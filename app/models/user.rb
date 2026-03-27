class User < ApplicationRecord
  # users can be admins (head office) or distributor staff
  belongs_to :distributor, optional: true

  def admin?
    role == "admin"
  end

  def distributor_user?
    role == "distributor"
  end
end
