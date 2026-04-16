class Rating < ApplicationRecord
  def total_reviews
    positive_reviews.to_i + negative_reviews.to_i
  end

  def good_percentage
    return 0 if total_reviews.zero?
    ((positive_reviews.to_f / total_reviews) * 100).round
  end

  def bad_percentage
    return 0 if total_reviews.zero?
    ((negative_reviews.to_f / total_reviews) * 100).round
  end

  def self.total_positive
    sum(:positive_reviews).to_i
  end

  def self.total_negative
    sum(:negative_reviews).to_i
  end

  def self.fleet_total
    total_positive + total_negative
  end

  def self.fleet_good_percentage
    return 0 if fleet_total.zero?
    ((total_positive.to_f / fleet_total) * 100).round
  end

  def self.fleet_bad_percentage
    return 0 if fleet_total.zero?
    ((total_negative.to_f / fleet_total) * 100).round
  end
end
