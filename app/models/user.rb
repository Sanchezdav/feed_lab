class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :posts
  has_many :comments
  has_many :likes

  has_many :follows, foreign_key: :follower_id
  has_many :following, through: :follows, source: :followed
  has_many :reverse_follows, class_name: "Follow", foreign_key: :followed_id
  has_many :followers, through: :reverse_follows, source: :follower

  def followers_count
    followers.count
  end

  def following_count
    following.count
  end
end
