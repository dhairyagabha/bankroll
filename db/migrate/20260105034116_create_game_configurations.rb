class CreateGameConfigurations < ActiveRecord::Migration[8.1]
  def change
    create_table :game_configurations do |t|
      t.references :game, null: false, foreign_key: true
      t.integer :starting_amount
      t.integer :pass_go
      t.integer :jail_out

      t.timestamps
    end
  end
end
