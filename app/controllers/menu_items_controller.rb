class MenuItemsController < ApplicationController
  before_action :set_menu
  before_action :set_menu_item, only: [:show]

  def index
    render json: @menu.menu_items
  end

  def show
    render json: @menu_item
  end

  private

  def set_menu
    @menu = Menu.find_by(id: params[:menu_id])
    render json: { error: "Menu not found" }, status: :not_found unless @menu
  end

  def set_menu_item
    @menu_item = @menu.menu_items.find_by(id: params[:id])
    render json: { error: "MenuItem not found" }, status: :not_found unless @menu_item
  end
end
