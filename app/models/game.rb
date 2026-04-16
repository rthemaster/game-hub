class Game < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :description, presence: true
  validates :url, presence: true

  before_validation :normalize_url

  private

  def normalize_url
    return if url.blank?
    self.url = url.strip
    self.url = "/#{url}" unless url.start_with?("/")
  end
end
