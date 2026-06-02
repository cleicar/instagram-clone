class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.references :user, null: false, foreign_key: true
      t.text :caption
      t.integer :likes_count
      t.datetime :published_at

      t.timestamps
    end
  end
end
