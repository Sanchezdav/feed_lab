class PostsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post, only: [ :show, :edit, :update, :destroy, :like, :unlike ]

  def index
    @posts = Post.all.order(created_at: :desc)
  end

  def show
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.new(post_params)

    if @post.save
      redirect_to root_path, notice: "Post created!"
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to @post, notice: "Post updated!"
    else
      render :edit
    end
  end

  def destroy
    @post.destroy
    redirect_to root_path, notice: "Post deleted!"
  end

  def like
    Like.create!(user: current_user, post: @post)

    redirect_to request.referrer || root_path
  rescue ActiveRecord::RecordInvalid
    redirect_to request.referrer || root_path
  end

  def unlike
    like = @post.likes.find_by(user: current_user)
    like&.destroy

    redirect_to request.referrer || root_path
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:body)
  end
end
