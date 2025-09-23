class MenusController < ApplicationController
  def index
    render json: Menu.all
  end

  def show
    menu = Menu.find_by(id: params[:id])
    if menu
      render json: menu
    else
      render json: { error: "Menu not found" }, status: 404
    end
  end
end
