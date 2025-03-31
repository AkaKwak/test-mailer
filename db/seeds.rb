# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Création des utilisateurs de test
users = [
  { email_address: "user@rails.com", password: "123456" },
  { email_address: "admin@rails.com", password: "123456" },
  { email_address: "test@rails.com", password: "123456" }
]

users.each do |user_data|
  User.find_or_create_by!(email_address: user_data[:email_address]) do |user|
    user.password = user_data[:password]
    user.password_confirmation = user_data[:password]
  end
end

puts "Created/Updated #{users.size} users"

# Création des posts de test
posts = [
  {
    title: "Bienvenue sur le blog Rails 8.0.2",
    content: "Ceci est un article de bienvenue pour notre nouveau blog construit avec Rails 8.0.2. Nous allons explorer les nouvelles fonctionnalités et les meilleures pratiques.",
    user: User.find_by(email_address: "user@rails.com")
  },
  {
    title: "Les avantages de Rails 8.0.2",
    content: "Rails 8.0.2 apporte de nombreuses améliorations, notamment un système d'authentification natif, une meilleure gestion des assets avec Propshaft, et des performances améliorées.",
    user: User.find_by(email_address: "admin@rails.com")
  },
  {
    title: "Comment utiliser le système d'authentification",
    content: "Le nouveau système d'authentification de Rails 8.0.2 est simple à utiliser. Il inclut la gestion des sessions, la réinitialisation des mots de passe et la protection des routes.",
    user: User.find_by(email_address: "test@rails.com")
  },
  {
    title: "Les bonnes pratiques de développement Rails",
    content: "Voici quelques bonnes pratiques à suivre lors du développement d'une application Rails : utiliser les concerns, suivre le principe DRY, et bien organiser son code.",
    user: User.find_by(email_address: "user@rails.com")
  },
  {
    title: "Configuration de Tailwind CSS",
    content: "Dans Rails 8.0.2, Tailwind CSS est intégré de manière native. Voici comment le configurer et l'utiliser efficacement dans votre application.",
    user: User.find_by(email_address: "admin@rails.com")
  }
]

posts.each do |post_data|
  Post.find_or_create_by!(title: post_data[:title]) do |post|
    post.content = post_data[:content]
    post.user = post_data[:user]
  end
end

puts "Created/Updated #{posts.size} posts"
