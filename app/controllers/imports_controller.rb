class ImportsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:import_json]
  require 'json'

  def import_json
    logs = []
    success = true
    begin
      file = params[:file]
      raise 'No file uploaded' unless file
      data = JSON.parse(file.read)
      data['restaurants'].each do |restaurant_data|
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
            success = false
          end
          restaurant_log[:menus] << menu_log
        end
        logs << restaurant_log
      end
    rescue => e
      logs << { error: e.message }
      success = false
    end
    render json: { logs: logs, success: success }
  end
end
