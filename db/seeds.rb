# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create Users (some will be creators, some will act as editors)
alice = User.find_or_create_by!(email: "alice@example.com") do |u|
  u.name         = "Alice Johnson"
  u.DOB          = "1990-04-15"
  u.phone_number = "01012345678"
  u.address      = "10 Cairo St, Cairo"
end

bob = User.find_or_create_by!(email: "bob@example.com") do |u|
  u.name         = "Bob Smith"
  u.DOB          = "1985-08-22"
  u.phone_number = "01098765432"
  u.address      = "5 Alexandria Ave, Alexandria"
end

carol = User.find_or_create_by!(email: "carol@example.com") do |u|
  u.name         = "Carol White"
  u.DOB          = "1995-01-30"
  u.phone_number = "01155554444"
  u.address      = "22 Luxor Rd, Luxor"
end

# Create Posts (each with a creator)
post1 = Post.find_or_create_by!(title: "Getting Started with Rails") do |p|
  p.content    = "Rails is a web-application framework that includes everything needed to create database-backed web applications."
  p.creator_id = alice.id
end

post2 = Post.find_or_create_by!(title: "Understanding ActiveRecord Associations") do |p|
  p.content    = "ActiveRecord associations make it easy to declare the relationship between two models."
  p.creator_id = bob.id
end

post3 = Post.find_or_create_by!(title: "Many-to-Many Relationships in Rails") do |p|
  p.content    = "A many-to-many relationship requires a join table that references both models."
  p.creator_id = carol.id
end

# Assign editors to posts via PostEditor join model
PostEditor.find_or_create_by!(post: post1, user_id: bob.id)   # Bob edits Alice's post
PostEditor.find_or_create_by!(post: post1, user_id: carol.id) # Carol edits Alice's post
PostEditor.find_or_create_by!(post: post2, user_id: alice.id) # Alice edits Bob's post
PostEditor.find_or_create_by!(post: post3, user_id: bob.id)   # Bob edits Carol's post

puts "Seeded:"
puts "  #{User.count} users"
puts "  #{Post.count} posts"
puts "  #{PostEditor.count} post_editors"
