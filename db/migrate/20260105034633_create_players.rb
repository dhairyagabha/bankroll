class CreatePlayers < ActiveRecord::Migration[8.1]
  def change
    create_table :players do |t|
      t.string :name
      t.references :game, null: false, foreign_key: true
      t.references :user, null: true, foreign_key: true
      t.boolean :is_host, default: false

      t.timestamps
    end
  end
end
