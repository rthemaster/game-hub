class Setting < ApplicationRecord
  validates :site_name, presence: true
  validates :description, presence: true
end
