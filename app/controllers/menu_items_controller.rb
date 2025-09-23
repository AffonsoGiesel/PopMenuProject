class MenuItemsController < ApplicationController
  def index
    if params[:menu_id]
      menu = Menu.find_by(id: params[:menu_id])
      return render json: { error: "Menu not found" }, status: 404 unless menu
      render json: menu.menu_items
    else
      render json: MenuItem.all
    end
  end

  def show
    menu_item = if params[:menu_id]
                  menu = Menu.find_by(id: params[:menu_id])
                  return render json: { error: "Menu not found" }, status: 404 unless menu
                  menu.menu_items.find_by(id: params[:id])
                else
                  MenuItem.find_by(id: params[:id])
                end

    if menu_item
      render json: menu_item
    else
      render json: { error: "MenuItem not found" }, status: 404
    end
  end
end
