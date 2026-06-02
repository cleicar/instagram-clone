class User < ApplicationRecord
  has_many :posts, dependent: :destroy
  has_many :stories, dependent: :destroy
  has_many :comments, dependent: :destroy

  has_one_attached :avatar

  validates :username, presence: true, uniqueness: true
  validates :display_name, presence: true
end
