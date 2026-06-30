Rails.application.routes.draw do

  namespace :api do 
    namespace :v1 do
      post 'login', to: 'auth#login'

      resources :brands, only: [:index, :show]
      resources :products, only: [:index, :show]
      resources :orders, only: [:create, :index, :show]
    end
  end
end
