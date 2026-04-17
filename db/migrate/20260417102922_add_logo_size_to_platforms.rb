class AddLogoSizeToPlatforms < ActiveRecord::Migration[8.1]
  def change
    add_column :platforms, :logo_size, :integer
  end
end
