class AddGamesCountToPlatforms < ActiveRecord::Migration[8.1]
  def change
    add_column :platforms, :games_count, :integer
  end
end
