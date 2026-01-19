class User < ApplicationRecord
  has_secure_password

  validates :email, presence: true, uniqueness: true
  normalizes :email, with: ->(email) { email.downcase.strip }

  has_many :projects, class_name: "Project", foreign_key: :owner_id, dependent: :destroy
  has_many :assigned_issues, class_name: "Issue", foreign_key: :assignee_id
end
