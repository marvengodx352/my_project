class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :name
      t.date :date
      t.string :description
      t.references :category, null: false, foreign_key: true
      t.references :user,null: false,foreign_key: true
      t.timestamps
    end
  end
end
