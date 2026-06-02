# frozen_string_literal: true

require "faker"

Faker::Config.locale = "en"

puts "Clearing existing data..."
Comment.delete_all
Post.delete_all
Story.delete_all
User.delete_all

fixtures_root = Rails.root.join("db/seeds/fixtures")

puts "Creating users..."
users = 8.times.map do |i|
  username = Faker::Internet.unique.username(specifier: 5..12, separators: %w[_])
  user = User.create!(
    username: username,
    display_name: Faker::Name.name
  )
  avatar_path = fixtures_root.join("avatars", "avatar#{i + 1}.jpg")
  user.avatar.attach(io: File.open(avatar_path), filename: "avatar#{i + 1}.jpg", content_type: "image/jpeg")
  user
end

puts "Creating stories..."
users.first(5).each_with_index do |user, i|
  story = Story.create!(user: user, expires_at: 24.hours.from_now)
  cover_path = fixtures_root.join("stories", "story#{i + 1}.jpg")
  story.cover.attach(io: File.open(cover_path), filename: "story#{i + 1}.jpg", content_type: "image/jpeg")
end

puts "Creating posts..."
posts = 15.times.map do |i|
  user = users.sample
  post = Post.create!(
    user: user,
    caption: Faker::Lorem.sentence(word_count: 8, supplemental: true, random_words_to_add: 2),
    likes_count: rand(42..125_000),
    published_at: rand(1..7).days.ago + rand(0..86_400).seconds
  )
  image_path = fixtures_root.join("posts", "post#{i + 1}.jpg")
  post.image.attach(io: File.open(image_path), filename: "post#{i + 1}.jpg", content_type: "image/jpeg")
  post
end

puts "Creating comments..."
posts.each do |post|
  rand(2..4).times do
    Comment.create!(
      post: post,
      user: (users - [post.user]).sample,
      body: Faker::Lorem.sentence(word_count: rand(3..12)),
      created_at: post.published_at + rand(1..3600).seconds
    )
  end
end

puts "Done! #{User.count} users, #{Story.count} stories, #{Post.count} posts, #{Comment.count} comments."
