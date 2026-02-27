class Review < ApplicationRecord
  RATING = [ 0, 1, 2, 3, 4, 5 ]
  belongs_to :list

  validates :comment, presence: true
  validates :rating, presence: true, inclusion: { in: RATING  }, numericality: { only_integer: true }
end
