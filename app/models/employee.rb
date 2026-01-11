class Employee < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :department, optional: true

  belongs_to :manager, class_name: "Employee", optional: true
  has_many :subordinates, class_name: "Employee", foreign_key: "manager_id"
  has_many :bank_cards, dependent: :destroy
  belongs_to :position, optional: true
  # def full_name
  #   "#{last_name} #{first_name}"
  # end

  # after_create :create_user_if_missing
  #
  # private
  #
  # def create_user_if_missing
  #   return if user.present?
  #
  #   create_user!(
  #     email: "#{first_name}.#{last_name}@company.com".downcase,
  #     password: SecureRandom.hex(8)
  #   )
  # end
end
