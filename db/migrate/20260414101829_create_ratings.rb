class CreateRatings < ActiveRecord::Migration[8.1]
  def change
    create_table :ratings do |t|
      t.string :game_name
      t.integer :positive_reviews
      t.integer :negative_reviews

      t.timestamps
    end
  end
end
