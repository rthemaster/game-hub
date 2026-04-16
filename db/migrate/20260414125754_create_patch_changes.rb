class CreatePatchChanges < ActiveRecord::Migration[8.1]
  def change
    create_table :patch_changes do |t|
      t.references :patch_note, null: false, foreign_key: true
      t.string :change_type
      t.text :description

      t.timestamps
    end
  end
end
