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

  def self.feed_for(user)
    where(user_id: user.following.pluck(:id))
      .order(created_at: :desc)
  end

  def liked_by?(user)
    likes.exists?(user: user)
  end
end
