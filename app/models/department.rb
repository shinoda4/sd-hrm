class Department < ApplicationRecord
  has_many :employees
  has_one :manager, class_name: "Employee"
  belongs_to :parent, class_name: "Department", optional: true
  has_many :children, class_name: "Department", foreign_key: "parent_id"
end
