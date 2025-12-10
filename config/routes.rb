Rails.application.routes.draw do
  post "/signup", to: "users#create"
  post "/login",  to: "auth#create"

  resources :songs, only: [ :index, :show, :create, :update, :destroy ]

  # optional: to fetch the current user
  get "/me", to: "users#show"
end
