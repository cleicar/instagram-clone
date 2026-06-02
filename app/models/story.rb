class Story < ApplicationRecord
  belongs_to :user

  has_one_attached :cover

  scope :active, -> { where("expires_at > ?", Time.current) }

  validates :expires_at, presence: true
end
