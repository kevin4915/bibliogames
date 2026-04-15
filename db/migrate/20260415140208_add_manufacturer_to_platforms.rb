class AddManufacturerToPlatforms < ActiveRecord::Migration[8.1]
  def change
    add_column :platforms, :manufacturer, :string
  end
end
