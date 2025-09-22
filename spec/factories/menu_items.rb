FactoryBot.define do
  factory :menu_item do
    name { Faker::Food.ingredient }
    description { Faker::Food.description }
    price { rand(5.0..50.0).round(2) }
    menu
  end
end
