class MangasController < ApplicationController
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
end