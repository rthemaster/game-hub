class CreateScores < ActiveRecord::Migration[8.1]
  def change
    create_table :scores do |t|
      t.string :game_key
      t.string :player_name
      t.integer :value

      t.timestamps
    end
  end
end
