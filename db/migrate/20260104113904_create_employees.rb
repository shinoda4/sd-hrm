class CreateEmployees < ActiveRecord::Migration[8.1]
  def change
    create_table :employees do |t|
      t.string :first_name
      t.string :last_name
      t.string :email
      t.references :user, null: true, foreign_key: true
      t.references :department, null: true, foreign_key: true
      t.references :manager, null: true, foreign_key: { to_table: :employees }

      t.timestamps
    end
  end
end
