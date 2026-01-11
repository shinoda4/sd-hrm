class CreateBankCards < ActiveRecord::Migration[8.1]
  def change
    create_table :bank_cards do |t|
      t.references :employee, null: false, foreign_key: true
      t.string :bank_name
      t.string :card_number
      t.string :branch_name
      t.boolean :is_default

      t.timestamps
    end
  end
end
