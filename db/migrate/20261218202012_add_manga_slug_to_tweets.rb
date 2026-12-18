class AddMangaSlugToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :manga_slug, :string
    add_index :tweets, :manga_slug
  end
end