require 'json'

class JsonMenuImporter
  attr_reader :logs, :success

  def initialize(json_path)
    @json_path = json_path
    @logs = []
    @success = true
  end

  def import
    begin
      data = JSON.parse(File.read(@json_path))
      data['restaurants'].each do |restaurant_data|
        if restaurant_data['name'].nil? || restaurant_data['name'].to_s.strip.empty?
          @logs << { error: 'Restaurant name is missing or invalid', data: restaurant_data }
          @success = false
          next
        end
        restaurant = Restaurant.find_or_create_by(name: restaurant_data['name'])
        restaurant_log = { restaurant: restaurant.name, menus: [] }
        (restaurant_data['menus'] || []).each do |menu_data|
          menu = restaurant.menus.find_or_create_by(name: menu_data['name'])
          menu_log = { menu: menu.name, items: [] }
          items = menu_data['menu_items'] || menu_data['dishes'] || []
          items.each do |item_data|
            menu_item = MenuItem.find_or_create_by(name: item_data['name'], price: item_data['price'])
            menu.menu_items << menu_item unless menu.menu_items.include?(menu_item)
            menu_log[:items] << { name: menu_item.name, price: menu_item.price, status: 'imported' }
          rescue => e
            menu_log[:items] << { name: item_data['name'], price: item_data['price'], status: "error: #{e.message}" }
            @success = false
          end
          restaurant_log[:menus] << menu_log
        end
        @logs << restaurant_log
      end
    rescue => e
      @logs << { error: e.message }
      @success = false
    end
    { logs: @logs, success: @success }
  end
end
