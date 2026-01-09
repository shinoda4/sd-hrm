class CreatePositions < ActiveRecord::Migration[8.1]
  def change
    create_table :positions do |t|
      t.string :name
      t.text :description,  null: true, default: ""

      t.timestamps
    end
  end
end
