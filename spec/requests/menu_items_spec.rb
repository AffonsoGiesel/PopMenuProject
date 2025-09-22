require "rails_helper"

RSpec.describe "MenuItems API", type: :request do
  let!(:menu) { create(:menu) }
  let!(:menu_items) { create_list(:menu_item, 3, menu: menu) }
  let(:menu_id) { menu.id }
  let(:menu_item_id) { menu_items.first.id }

  describe "GET /menus/:menu_id/menu_items" do
    before { get "/menus/#{menu_id}/menu_items" }

    it "returns all items for the menu" do
      expect(JSON.parse(response.body).size).to eq(3)
    end

    it "returns status 200" do
      expect(response).to have_http_status(200)
    end
  end

  describe "GET /menus/:menu_id/menu_items/:id" do
    context "when menu item exists" do
      before { get "/menus/#{menu_id}/menu_items/#{menu_item_id}" }

      it "returns the menu item" do
        expect(JSON.parse(response.body)["id"]).to eq(menu_item_id)
      end

      it "returns status 200" do
        expect(response).to have_http_status(200)
      end
    end

    context "when menu item does not exist" do
      before { get "/menus/#{menu_id}/menu_items/999999" }

      it "returns error message" do
        expect(JSON.parse(response.body)["error"]).to eq("MenuItem not found")
      end

      it "returns status 404" do
        expect(response).to have_http_status(404)
      end
    end
  end
end
