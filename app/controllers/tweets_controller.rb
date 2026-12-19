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
  before_action :set_topic, only: [:index, :new, :create]

  def index
    scope = Tweet.includes(:user).order(created_at: :desc)
    scope = scope.where(manga_slug: @manga[:slug]) if @manga
    scope = scope.where(topic: @topic) if @topic.present?
    @tweets = scope
  end

  def new
    @tweet = Tweet.new(
      manga_slug: @manga&.dig(:slug),
      topic: @topic
    )
  end

  def create
    @tweet = current_user.tweets.build(tweet_params)
    @tweet.manga_slug = @manga[:slug] if @manga
    @tweet.topic = @topic if @topic.present?

    if @tweet.save
      redirect_to target_tweets_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_manga
    return if params[:manga_id].blank?

    @manga = MANGA_LIST.find { |m| m[:slug] == params[:manga_id] }
  end

  def set_topic
    @topic = params[:topic].presence || params.dig(:tweet, :topic).presence
  end

  def target_tweets_path
    if @manga
      manga_tweets_path(@manga[:slug], topic: @topic)
    else
      tweets_path
    end
  end

  def tweet_params
    params.require(:tweet).permit(:body, :manga_slug, :topic)
  end
end

def index
    @mangas = MANGA_LIST

    if @manga
      scope = Tweet.includes(:user).order(created_at: :asc)
      scope = scope.where(manga_slug: @manga[:slug])
      scope = scope.where(topic: @topic) if @topic.present?
      @tweets = scope
    else
      @tweets = Tweet.none
    end
    @new_tweet = Tweet.new(manga_slug: @manga&.dig(:slug), topic: @topic)
  end