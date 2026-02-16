class FeedController < ApplicationController
  before_action :authenticate_user!

  def index
    @posts = current_user.following.map(&:posts).flatten.sort_by(&:created_at).reverse
  end
end
