class TweetsController < ApplicationController
  MANGA_LIST = [
    { slug: "world-trigger", title: "ワールドトリガー" },
    { slug: "hunter-x-hunter", title: "HUNTER×HUNTER" },
    { slug: "bleach", title: "ブリーチ" },
    { slug: "sakamoto-days", title: "SAKAMOTO DAYS" },
    { slug: "jujutsu-kaisen", title: "呪術廻戦" },
    { slug: "shingeki-no-kyojin", title: "進撃の巨人" },
    { slug: "witch-watch", title: "WHICH WATCH" },
    { slug: "chainsaw-man", title: "チェンソーマン" },
    { slug: "kimetsu-no-yaiba", title: "鬼滅の刃" },
    { slug: "kagurabachi", title: "カグラバチ" }
  ].freeze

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

    @manga = MANGA_LIST.find { |m| m[:slug] == params[:manga_id] }
  end

  def tweet_params
    params.require(:tweet).permit(:body, :manga_slug)
  end
end