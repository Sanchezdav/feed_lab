class Post < ApplicationRecord
  belongs_to :user
  has_many :comments
  has_many :likes

  validates :body, presence: true

  def likes_count
    likes.count
  end

  def comments_count
    comments.count
  end

  def liked_by?(user)
    likes.exists?(user: user)
  end
end
