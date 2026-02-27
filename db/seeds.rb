puts "🌱 Seeding database..."
puts "⚠️  WARNING: This will create intentionally problematic data"

# Create users
puts "Creating users..."
users = []

20.times do |i|
  user = User.create!(
    email: "user#{i}@test.com",
    username: "user#{i}",
    password: "password",
    password_confirmation: "password"
  )
  users << user
  print "."
end

puts "\n✅ Created #{users.count} users"

# Create follows
puts "Creating follows..."
follow_count = 0

users.each do |user|
  other_users = users.sample(rand(3..8))

  other_users.each do |other_user|
    next if user == other_user

    begin
      Follow.create!(follower: user, followed: other_user)
      follow_count += 1
      print "."
    rescue ActiveRecord::RecordInvalid
    end
  end
end

puts "\n✅ Created #{follow_count} follows"

# Create posts
puts "Creating posts..."
post_count = 0

users.each do |user|
  rand(5..15).times do |i|
    Post.create!(
      user: user,
      body: ("This is post ##{i + 1} from #{user.username}. #{Faker::Lorem.paragraph(sentence_count: rand(1..3))}" rescue "This is post ##{i + 1} from #{user.username}. Just some thoughts on Rails and life.")
    )
    post_count += 1
    print "."
  end
end

puts "\n✅ Created #{post_count} posts"

# Create likes
puts "Creating likes..."
like_count = 0

users.each do |user|
  random_posts = Post.all.sample(rand(10..30))

  random_posts.each do |post|
    begin
      Like.create!(user: user, post: post)
      like_count += 1
      print "."
    rescue ActiveRecord::RecordInvalid
    end
  end
end

puts "\n✅ Created #{like_count} likes"

# Create comments
puts "Creating comments..."
comment_count = 0

users.each do |user|
  random_posts = Post.all.sample(rand(5..15))

  random_posts.each do |post|
    Comment.create!(
      user: user,
      post: post,
      body: "Great post! #{[ '👍', '🔥', '💯', '✨', '' ].sample}"
    )
    comment_count += 1
    print "."
  end
end

puts "\n✅ Created #{comment_count} comments"

# Summary
puts "\n" + "="*50
puts "🎉 Seeding complete!"
puts "="*50
puts "📊 Summary:"
puts "  Users:    #{User.count}"
puts "  Posts:    #{Post.count}"
puts "  Follows:  #{Follow.count}"
puts "  Likes:    #{Like.count}"
puts "  Comments: #{Comment.count}"
puts "="*50
puts "\n🔑 Login credentials:"
puts "  Email:    user0@test.com"
puts "  Password: password"
puts "\n💡 Try user1@test.com, user2@test.com, etc."
puts "="*50
