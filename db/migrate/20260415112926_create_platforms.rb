class CreatePlatforms < ActiveRecord::Migration[8.1]
  def change
    create_table :platforms do |t|
      t.string :name
      t.integer :igdb_id
      t.string :cover_url

      t.timestamps
    end
  end
end
