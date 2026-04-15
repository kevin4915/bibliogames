class AddCoverUrlToGames < ActiveRecord::Migration[8.1]
  def change
    add_column :games, :cover_url, :string
  end
end
