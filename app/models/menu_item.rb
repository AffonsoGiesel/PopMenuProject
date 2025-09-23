class MenuItem < ApplicationRecord
  has_and_belongs_to_many :menus

  validates :name, presence: true
  validates :price, presence: true

  validate :unique_name_per_menu

  private
  def unique_name_per_menu
    return if menus.empty? || name.blank?
    menus.each do |menu|
      next unless menu.persisted?
      # Usa o join table menus_menu_items
      if MenuItem.joins(:menus).where(menus: { id: menu.id }, name: name).where.not(id: id).exists?
        errors.add(:name, "has already been taken in this menu")
      end
    end
  end
end
