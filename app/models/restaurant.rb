class Restaurant < ApplicationRecord
  has_many :reviews, dependent: :destroy

  # my_restaurant.reviews => gives us an 'array' like data type
end
