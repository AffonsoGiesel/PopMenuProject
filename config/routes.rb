Rails.application.routes.draw do
  resources :restaurants, only: [:index, :show] do
    resources :menus, only: [:index, :show]
  end

  resources :menus, only: [:index, :show] do
    resources :menu_items, only: [:index, :show]
  end

  post 'import_json', to: 'imports#import_json'
end
