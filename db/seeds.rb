# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# db/seeds.rb

puts "🌱 开始填充数据..."

puts "🏢 创建部门..."

hq = Department.create!(
  name: "总经办",
  description: "公司最高决策机构"
)

tech = Department.create!(
  name: "技术部",
  description: "负责所有软件研发与维护",
  parent: hq
)

hr_dept = Department.create!(
  name: "人力资源部",
  description: "负责招聘、薪资与考勤",
  parent: hq
)

work_dept = Department.create!(
  name: "工作部门",
  description: "日常工作",
  parent: hq
)

puts "👤 创建管理员..."
admin_user = User.create!(
  email: "admin@example.com",
  password: "password",
  password_confirmation: "password",
  role: :admin
)

position = Position.create!(
  name: "员工"
)

puts "✅ 数据填充完成！"
puts "---------------------------------"
puts "管理员账号: admin@example.com / password"
