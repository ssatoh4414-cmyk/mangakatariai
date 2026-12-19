class AddTopicToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :topic, :string
  end
end
