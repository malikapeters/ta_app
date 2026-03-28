Rails.application.routes.draw do
  get "dashboard/index"
  # ensures first page opened is the login page
  root "sessions#new"

  get    "/login",  to: "sessions#new"
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  # functionality for admin user
  namespace :admin do
    get "/", to: "dashboard#index", as: :dashboard
    resources :distributors
    resources :products
    resources :skus
  end

  # functionality for distributor user
  resources :orders, only: [ :index, :new, :create, :show ]
  resources :skus, only: [ :index ]
end
