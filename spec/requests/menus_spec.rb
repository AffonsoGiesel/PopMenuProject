require "rails_helper"

RSpec.describe "Menus API", type: :request do
  let!(:restaurant) { create(:restaurant) }
  let!(:menus) { create_list(:menu, 3, restaurant: restaurant) }
  let(:menu_id) { menus.first.id }

  describe "GET /menus" do
    before { get "/menus" }

    it "returns all menus" do
      expect(JSON.parse(response.body).size).to eq(3)
    end

    it "returns status 200" do
      expect(response).to have_http_status(200)
    end
  end

  describe "GET /menus/:id" do
    context "when menu exists" do
      before { get "/menus/#{menu_id}" }

      it "returns the menu" do
        expect(JSON.parse(response.body)["id"]).to eq(menu_id)
      end

      it "returns status 200" do
        expect(response).to have_http_status(200)
      end
    end

    context "when menu does not exist" do
      before { get "/menus/999999" }

      it "returns error message" do
        expect(JSON.parse(response.body)["error"]).to eq("Menu not found")
      end

      it "returns status 404" do
        expect(response).to have_http_status(404)
      end
    end
  end

  describe "GET /restaurants/:id/menus" do
    before { get "/restaurants/#{restaurant.id}/menus" }

    it "returns all menus for the restaurant" do
      expect(JSON.parse(response.body).size).to eq(3)
    end

    it "returns status 200" do
      expect(response).to have_http_status(200)
    end
  end
end
