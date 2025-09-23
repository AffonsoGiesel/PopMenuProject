require 'rails_helper'
require 'json_menu_importer'

describe JsonMenuImporter do
  let(:json_path) { Rails.root.join('db', 'restaurant_data.json') }
  subject { described_class.new(json_path) }

  it 'imports restaurants, menus, and menu items from JSON' do
    result = subject.import
    expect(result[:success]).to eq(true)
    expect(result[:logs]).to be_an(Array)
    expect(Restaurant.count).to be > 0
    expect(Menu.count).to be > 0
    expect(MenuItem.count).to be > 0
    expect(result[:logs].first).to have_key(:restaurant)
    expect(result[:logs].first).to have_key(:menus)
  end

  it 'logs errors for invalid data' do
    allow(File).to receive(:read).and_return('{"restaurants": [{"name": null}]}')
    result = subject.import
    expect(result[:success]).to eq(false)
    expect(result[:logs].last).to have_key(:error)
  end
end
