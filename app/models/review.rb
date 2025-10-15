class Review < ApplicationRecord
  belongs_to :restaurant
  validates :content, presence: true

  # my_review.restaurant => will return the instance of restaurant
end
