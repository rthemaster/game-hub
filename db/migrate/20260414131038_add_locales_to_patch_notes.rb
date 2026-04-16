class AddLocalesToPatchNotes < ActiveRecord::Migration[8.1]
  def change
    add_column :patch_notes, :headline_nl, :string
    add_column :patch_notes, :headline_es, :string
  end
end
