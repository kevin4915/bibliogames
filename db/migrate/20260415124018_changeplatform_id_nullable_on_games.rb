class ChangeplatformIdNullableOnGames < ActiveRecord::Migration[8.1]
  def change
    change_column_null :games, :platform_id, true
  end
end
