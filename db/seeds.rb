# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Investor.destroy_all
Portfolio.destroy_all

investor1 = Investor.create!(name: "Karthik")
investor2 = Investor.create!(name: "Hari")

# Investor 1 portfolios
p1 = Portfolio.create!(
  investor: investor1,
  amount_invested: 100_000,
  value_30_days_ago: 100_000,
  current_value: 110_000 # +10%
)

p2 = Portfolio.create!(
  investor: investor1,
  amount_invested: 50_000,
  value_30_days_ago: 50_000,
  current_value: 52_500 # +5%
)

p3 = Portfolio.create!(
  investor: investor1,
  amount_invested: 25_000,
  value_30_days_ago: 25_000,
  current_value: 27_500 # +10%
)

# Investor 2 portfolios
Portfolio.create!(
  investor: investor2,
  amount_invested: 200_000,
  value_30_days_ago: 200_000,
  current_value: 190_000 # -5%
)

Portfolio.create!(
  investor: investor2,
  amount_invested: 300_000,
  value_30_days_ago: 300_000,
  current_value: 315_000 # +5%
)
#puts "Seeded #{Investor.count} investors and #{Portfolio.count} portfolios."