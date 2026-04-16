class PatchNote < ApplicationRecord
  has_many :patch_changes, dependent: :destroy
end
