class Department < ApplicationRecord
  has_many :employees

  # 自连接：允许部门有子部门
  belongs_to :parent, class_name: "Department", optional: true
  has_many :children, class_name: "Department", foreign_key: "parent_id"
end
