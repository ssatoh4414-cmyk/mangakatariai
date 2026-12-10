class CreateTweets < ActiveRecord::Migration[8.1]
  def change
    create_table :tweets do |t|
      t.string :goal
      t.date :date
      t.text :memo
      t.time :time

      t.timestamps
    end
  end
end
