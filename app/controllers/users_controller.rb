class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user, only: [ :show, :follow, :unfollow ]

  def show
    @posts = @user.posts.order(created_at: :desc)

    @followers_count = @user.followers_count
    @following_count = @user.following_count
  end

  def follow
    Follow.create!(follower: current_user, followed: @user)

    redirect_to @user
  rescue ActiveRecord::RecordInvalid
    redirect_to @user
  end

  def unfollow
    follow = Follow.find_by(follower: current_user, followed: @user)
    follow&.destroy

    redirect_to @user
  end

  private

  def set_user
    @user = User.find(params[:id])
  end
end
