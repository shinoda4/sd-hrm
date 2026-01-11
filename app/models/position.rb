class Position < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  has_many :employees
  enum :role, { employee: 0, manager: 1, hr: 2, admin: 3 }, default: 0
end
