class AddReleaseOrderToPlatforms < ActiveRecord::Migration[8.1]
  def change
    add_column :platforms, :release_order, :integer
  end
end
