Rails.application.routes.draw do
  root "sessions#new"

  get    "/login",  to: "sessions#new"
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  namespace :admin do
    get "/", to: "dashboard#index", as: :dashboard
    resources :distributors
    resources :products
    resources :skus
  end

  resources :orders, only: [ :index, :new, :create, :show ]
  resources :skus, only: [ :index ]
end
