class CreatePatchNotes < ActiveRecord::Migration[8.1]
  def change
    create_table :patch_notes do |t|
      t.string :version
      t.string :note_type
      t.string :headline
      t.date :release_date

      t.timestamps
    end
  end
end
