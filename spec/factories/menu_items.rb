FactoryBot.define do
  factory :menu_item do
    name { Faker::Food.ingredient }
    description { Faker::Food.description }
    price { rand(5.0..50.0).round(2) }
    after(:create) do |menu_item, evaluator|
      if evaluator.menus
        menu_item.menus << evaluator.menus
      else
        menu = create(:menu)
        menu_item.menus << menu
      end
    end
  end
end
