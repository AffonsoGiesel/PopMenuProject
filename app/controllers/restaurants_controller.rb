class RestaurantsController < ApplicationController
  def index
    render json: Restaurant.all
  end

  def show
    restaurant = Restaurant.find_by(id: params[:id])
    if restaurant
      render json: restaurant
    else
      render json: { error: "Restaurant not found" }, status: :not_found
    end
  end
end
