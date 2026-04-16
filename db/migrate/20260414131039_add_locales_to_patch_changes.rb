class AddLocalesToPatchChanges < ActiveRecord::Migration[8.1]
  def change
    add_column :patch_changes, :description_nl, :text
    add_column :patch_changes, :description_es, :text
  end
end
