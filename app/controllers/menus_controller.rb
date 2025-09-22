class MenusController < ApplicationController
  before_action :set_menu, only: [:show]

  def index
    @menus = Menu.all
    render json: @menus
  end

  def show
    render json: @menu
  end

  private

  def set_menu
    @menu = Menu.find_by(id: params[:id])
    return if @menu.present?

    render json: { error: "Menu not found" }, status: :not_found
  end
end
