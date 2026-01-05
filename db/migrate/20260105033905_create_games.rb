class CreateGames < ActiveRecord::Migration[8.1]
  def change
    create_table :games do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name,     null: false
      t.string :status,   null: false, default: "active"
      t.string :join_code,null: false

      t.timestamps
    end
    add_index :games, :name, unique: true
    add_index :games, :join_code, unique: true
  end
end
