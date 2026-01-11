class BankCard < ApplicationRecord
  belongs_to :employee
  validates :card_number, presence: true, uniqueness: true

end
