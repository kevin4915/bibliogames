class CreateGames < ActiveRecord::Migration[8.1]
  def change
    create_table :games do |t|
      t.string :title
      t.integer :igdb_id
      t.references :platform, null: false, foreign_key: true

      t.timestamps
    end
  end
end
