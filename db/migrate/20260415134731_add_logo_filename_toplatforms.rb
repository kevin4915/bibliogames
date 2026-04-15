class AddLogoFilenameToplatforms < ActiveRecord::Migration[8.1]
  def change
    add_column :platforms, :logo_filename, :string
  end
end
