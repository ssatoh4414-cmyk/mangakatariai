class TweetsController < ApplicationController
  before_action :authenticate_user!
    def index
        @tweets = Tweet.all
  end
    def new
    @tweet = Tweet.new
  end

  def create
    @tweet = current_user.tweets.new(tweet_params)
    if @tweet.save
      redirect_to @tweet, notice: "投稿しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @tweet = Tweet.find(params[:id])
    @comments = @tweet.comments
    @comment = Comment.new
  end

  def edit
    @tweet = Tweet.find(params[:id])
  end

  def update
    @tweet = Tweet.find(params[:id])

    if @tweet.update(tweet_params)
      redirect_to @tweet, notice: "投稿を更新しました！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @tweet = Tweet.find(params[:id])
    @tweet.destroy

    redirect_to tweets_path, notice: "投稿を削除しました！"
  end

  private

  def tweet_params
    params.require(:tweet).permit(:body)   #ここは自分の作成したカラムに合わせて変更！！
  end
end




class TweetsController < ApplicationController
  before_action :set_manga, only: [:index, :new, :create]

  def index
    @tweets = if @manga
                Tweet.where(manga_slug: @manga[:slug]).includes(:user).order(created_at: :desc)
              else
                Tweet.includes(:user).order(created_at: :desc)
              end
  end

  def new
    @tweet = Tweet.new(manga_slug: @manga&.dig(:slug))
  end

  def create
    @tweet = current_user.tweets.build(tweet_params)
    @tweet.manga_slug = @manga[:slug] if @manga

    if @tweet.save
      redirect_to (@manga ? manga_tweets_path(@manga[:slug]) : tweets_path)
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_manga
    return if params[:manga_id].blank?

    @manga = MANGA_LIST.find { |m| m[:slug] == params[:manga_id] } # 定数化しておくと便利
  end

  def tweet_params
    params.require(:tweet).permit(:body)
  end
end