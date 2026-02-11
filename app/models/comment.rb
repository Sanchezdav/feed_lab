class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :post

  validates :body, presence: true

  def position
    post.comments.where("created_at < ?", created_at).count + 1
  end
end
