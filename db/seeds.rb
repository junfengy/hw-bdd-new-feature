# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed (or created alongside the db with db:setup).
#
# Examples:
#
#   cities = City.create([{ name: 'Chicago' }, { name: 'Copenhagen' }])
#   Mayor.create(name: 'Emanuel', city: cities.first)
require_relative '../app/models/user'
require_relative '../app/models/friendship'
require_relative '../app/models/language'
require_relative '../app/models/user_language'
require_relative '../app/models/post'
require_relative '../app/models/movie'

movies = [{ title: 'Aladdin', rating: 'G', release_date: '25-Nov-1992' },
          { title: 'The Terminator', rating: 'R', release_date: '26-Oct-1984' },
          { title: 'When Harry Met Sally', rating: 'R', release_date: '21-Jul-1989' },
          { title: 'The Help', rating: 'PG-13', release_date: '10-Aug-2011' },
          { title: 'Chocolat', rating: 'PG-13', release_date: '5-Jan-2001' },
          { title: 'Amelie', rating: 'R', release_date: '25-Apr-2001' },
          { title: '2001: A Space Odyssey', rating: 'G', release_date: '6-Apr-1968' },
          { title: 'The Incredibles', rating: 'PG', release_date: '5-Nov-2004' },
          { title: 'Raiders of the Lost Ark', rating: 'PG', release_date: '12-Jun-1981' },
          { title: 'Chicken Run', rating: 'G', release_date: '21-Jun-2000' }]

movies.each do |movie|
  Movie.create!(movie)
end

# Users
users = [
  { name: 'Alice', email: 'alice@example.com' },
  { name: 'Bob', email: 'bob@example.com' },
  { name: 'Charlie', email: 'charlie@example.com' }
]

users = users.map { |u| User.create!(u) }

# Friendships
# Alice and Bob are friends, Bob and Charlie are friends
friendships = [
  { user: users[0], friend: users[1] },
  { user: users[1], friend: users[0] }, # friendships are often bi-directional
  { user: users[1], friend: users[2] },
  { user: users[2], friend: users[1] }
]

friendships.each { |f| Friendship.create!(user_id: f[:user].id, friend_id: f[:friend].id) }

# Languages
languages = [
  { name: 'English', code: 'EN' },
  { name: 'Spanish', code: 'ES' },
  { name: 'French', code: 'FR' }
]

languages = languages.map { |l| Language.create!(l) }

# rake aborted!
# ActiveModel::UnknownAttributeError: unknown attribute 'user' for UserLanguage. (ActiveModel::UnknownAttributeError)

#       raise UnknownAttributeError.new(self, name)
# @TODO: do this after filling in the database schema
# UserLanguages
# UserLanguage.create!(user: users[0], language: languages[0])
# UserLanguage.create!(user: users[0], language: languages[2])
# UserLanguage.create!(user: users[1], language: languages[0])
# UserLanguage.create!(user: users[2], language: languages[1])

# Posts
# posts = [
#   { user: users[0], language: languages[0], content: 'Hello world!' },
#   { user: users[1], language: languages[0], content: 'Hi Alice!' },
#   { user: users[2], language: languages[1], content: '¡Hola a todos!' }
# ]

# posts.each { |p| Post.create!(p) }
