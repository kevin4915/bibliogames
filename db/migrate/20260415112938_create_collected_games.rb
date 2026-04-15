class CreateCollectedGames < ActiveRecord::Migration[8.1]
  def change
    create_table :collected_games do |t|
      t.references :user, null: false, foreign_key: true
      t.references :game, null: false, foreign_key: true

      t.timestamps
    end
  end
end
