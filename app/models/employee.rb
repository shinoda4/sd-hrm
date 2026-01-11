class Employee < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :department, optional: true
  has_many :bank_cards, dependent: :destroy
  belongs_to :position, optional: true
  has_many :departments
  after_commit :sync_user_role, on: [:create, :update], if: :saved_change_to_position_id?

  private

  def sync_user_role
    # 如果职位有定义的角色，则同步给用户
    if user.present? && position&.role.present?
      puts "sync_user_role: #{position.role}"
      user.update(role: position.role)
    end
  end
end
