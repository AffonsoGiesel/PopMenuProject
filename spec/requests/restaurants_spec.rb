require "rails_helper"

RSpec.describe "Restaurants API", type: :request do
  let!(:restaurants) { create_list(:restaurant, 3) }
  let(:restaurant_id) { restaurants.first.id }

  describe "GET /restaurants" do
    before { get "/restaurants" }

    it "returns all restaurants" do
      expect(JSON.parse(response.body).size).to eq(3)
    end

    it "returns status 200" do
      expect(response).to have_http_status(200)
    end
  end

  describe "GET /restaurants/:id" do
    context "when restaurant exists" do
      before { get "/restaurants/#{restaurant_id}" }

      it "returns the restaurant" do
        expect(JSON.parse(response.body)["id"]).to eq(restaurant_id)
      end

      it "returns status 200" do
        expect(response).to have_http_status(200)
      end
    end

    context "when restaurant does not exist" do
      before { get "/restaurants/999999" }

      it "returns error message" do
        expect(JSON.parse(response.body)["error"]).to eq("Restaurant not found")
      end

      it "returns status 404" do
        expect(response).to have_http_status(404)
      end
    end
  end

  describe "GET /restaurants/:id/menus" do
    let!(:restaurant) { create(:restaurant) }
    let!(:menus) { create_list(:menu, 2, restaurant: restaurant) }

    before { get "/restaurants/#{restaurant.id}/menus" }

    it "returns all menus for the restaurant" do
      expect(JSON.parse(response.body).size).to eq(2)
    end

    it "returns status 200" do
      expect(response).to have_http_status(200)
    end
  end
end
