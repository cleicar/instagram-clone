class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, -> { order(created_at: :asc) }, dependent: :destroy

  has_one_attached :image

  validates :caption, presence: true
  validates :likes_count, numericality: { greater_than_or_equal_to: 0 }
  validates :published_at, presence: true
end
