require "rails_helper"


RSpec.describe MenuItem, type: :model do
  let(:menu) { create(:menu, restaurant: create(:restaurant)) }
  subject { build(:menu_item) }

  describe "associations" do
    it { should have_and_belong_to_many(:menus) }
  end

  describe "validations" do
    it { should validate_presence_of(:name) }
    it { should validate_presence_of(:price) }
  end

  it "can be associated with multiple menus" do
    menu2 = create(:menu, restaurant: create(:restaurant))
    menu_item = build(:menu_item)
    menu_item.menus << menu
    menu_item.menus << menu2
    menu_item.save!
    expect(menu_item.menus).to include(menu, menu2)
  end
end
