Rails.application.routes.draw do
  devise_for :users
  root "pages#home"

  resources :platforms, only: [:show]
  resources :collected_games, only: [:create, :destroy]

  get "/collection", to: "collection#index"
  get "/collection/:platform_id", to: "collection#show", as: "collection_platform"
  get "/search/autocomplete", to: "search#autocomplete"

  match "/404", to: "errors#not_found", via: :all
  match "/500", to: "errors#internal_server_error", via: :all
end
