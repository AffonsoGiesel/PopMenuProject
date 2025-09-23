require "rails_helper"

RSpec.describe "MenuItems API", type: :request do
  let!(:restaurant) { create(:restaurant) }
  let!(:menu1) { create(:menu, restaurant: restaurant) }
  let!(:menu2) { create(:menu, restaurant: restaurant) }
  let!(:menu_item) do
    item = build(:menu_item, name: "Pizza")
    item.menus << menu1
    item.save!
    item
  end

  let(:menu_id) { menu1.id }
  let(:menu_item_id) { menu_item.id }

  describe "GET /menus/:menu_id/menu_items" do
    before { get "/menus/#{menu_id}/menu_items" }

    it "returns all items for the menu" do
      expect(JSON.parse(response.body).first["name"]).to eq("Pizza")
    end

    it "returns status 200" do
      expect(response).to have_http_status(200)
    end
  end

  describe "GET /menus/:menu_id/menu_items/:id" do
    context "when menu item exists" do
      before { get "/menus/#{menu_id}/menu_items/#{menu_item_id}" }

      it "returns the menu item" do
        expect(JSON.parse(response.body)["name"]).to eq("Pizza")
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

  describe "MenuItem in multiple menus" do
    before do
      menu2.menu_items << menu_item
      menu_item.reload
    end

    it "can belong to multiple menus" do
      expect(menu2.menu_items).to include(menu_item)
      expect(menu_item.menus).to include(menu1, menu2)
    end
  end

  describe "MenuItem name uniqueness" do
    it "does not allow duplicate names" do
      expect {
        item = build(:menu_item, name: "Pizza")
        item.menus << menu1
        item.save!
      }.to raise_error(ActiveRecord::RecordInvalid)
    end
  end
end
