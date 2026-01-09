class AddFullNameToEmployee < ActiveRecord::Migration[8.1]
  def change
    add_column :employees, :full_name, :string
  end
end
