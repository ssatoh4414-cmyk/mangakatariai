class MangasController < ApplicationController
  MANGA_DETAILS = {
    "world-trigger" => {
      title: "ワールドトリガー",
      author: "葦原大介",
      start_year: "2013年",
      topics: [
        { slug: "出会い・黒トリガー争奪戦・ボーダー入隊", label: "出会い・黒トリガー争奪戦・ボーダー入隊" },
        { slug: "大規模侵攻編", label: "大規模侵攻編" },
        { slug: "B級ランク戦編", label: "B級ランク戦編" },
        { slug: "遠征選抜試験編", label: "遠征選抜試験編" },
        { slug: "考察", label: "考察" }
      ]
    },
    "hunter-x-hunter" => {
      title: "HUNTER×HUNTER",
      author: "冨樫義博",
      start_year: "1998年",
      topics: [
        { slug: "ハンター試験編", label: "ハンター試験編" },
        { slug: "ヨークシンシティ編", label: "ヨークシンシティ編" },
        { slug: "グリードアイランド編", label: "グリードアイランド編" },
        { slug: "キメラ=アント編", label: "キメラ=アント編" },
        { slug: "会長選挙編", label: "会長選挙編" },
        { slug: "暗黒大陸・王位継承戦編", label: "暗黒大陸・王位継承戦編" },
        { slug: "考察", label: "考察" }
      ]
    }
    # 他の作品も同様に slug => { ... } で追加
  }.freeze

  def index
    @mangas = [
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
    ]
  end

  def show
    @slug = params[:id]
    @manga = MANGA_DETAILS.fetch(@slug) do
      index_item = index.find { |m| m[:slug] == @slug }
      {
        title: index_item ? index_item[:title] : @slug,
        author: "作者名",
        start_year: "連載開始年",
        topics: [
          { slug: "arc-1", label: "〇〇編" },
          { slug: "arc-2", label: "〇〇編" },
          { slug: "arc-3", label: "〇〇編" },
          { slug: "arc-4", label: "〇〇編" },
          { slug: "考察", label: "考察" }
        ]
      }
    end
  end
end