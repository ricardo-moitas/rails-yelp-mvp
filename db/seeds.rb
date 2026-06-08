# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# db/seeds.rb

puts "Cleaning database..."
Restaurant.destroy_all

puts "Creating restaurants..."
Restaurant.create!(
  [
    {
      name: "Le Bistrot d'Hubert",
      address: "Rue du Faubourg Saint-Honoré, Paris",
      phone_number: "+33 1 42 65 54 00",
      category: "french"
    },
    {
      name: "Sushisamba",
      address: "Heron Tower, Bishopsgate, London",
      phone_number: "+44 20 3640 7330",
      category: "japanese"
    },
    {
      name: "Trattoria da Enzo",
      address: "Via della Lungaretta, Roma",
      phone_number: "+39 06 58 12 260",
      category: "italian"
    },
    {
      name: "Le Bistro Belge",
      address: "Place de Grand Sablon, Brussels",
      phone_number: "+32 2 512 14 12",
      category: "belgian"
    },
    {
      name: "Grande Palácio Hong Kong",
      address: "Rua Pascoal de Melo, Lisbon",
      phone_number: "+351 21 355 55 55",
      category: "chinese"
    }
  ]
)

puts "Created #{Restaurant.count} restaurants successfully! 🚀"
