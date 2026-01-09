class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # 0: 普通员工, 1: 部门经理, 2: HR, 3: 超级管理员
  enum :role, { employee: 0, manager: 1, hr: 2, admin: 3 }

  has_one :employee, dependent: :destroy

  # # 创建账号后自动创建关联的空员工档案
  # after_create :create_employee_profile
  #
  # private
  # def create_employee_profile
  #   # 1. 定义词库 (你可以随意扩充这些词)
  #   adjectives = %w[
  #     Happy Brave Calm Eager Jolly Kind Lively Nice Proud Silly
  #     Swift Witty Zen Ancient Cyber Hyper Mega Retro Super Ultra
  #   ]
  #
  #   animals = %w[
  #     Bear Cat Dog Eagle Fox Goat Hawk Lion Owl Panda
  #     Rabbit Shark Tiger Wolf Zebra Badger Koala Otter
  #   ]
  #
  #   # 2. 随机抽取
  #   random_adj = adjectives.sample
  #   random_noun = animals.sample
  #   random_number = rand(100..9999) # 生成 100 到 9999 的随机数
  #
  #   # 3. 创建员工档案
  #   # 结果示例: First Name: "Happy", Last Name: "Panda-4521"
  #   create_employee!(
  #     first_name: random_adj,
  #     last_name: "#{random_noun}-#{random_number}",
  #     email: self.email # 顺便把 User 的邮箱同步过去，防止空值验证错误
  #   )
  # end
end
