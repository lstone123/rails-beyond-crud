Rails.application.routes.draw do
  resources :restaurants
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"


end


# resources :restaurants

# # READ ALL
# get 'restaurants', to: 'restaurants#index'

# # READ ONE
# get 'restaurants/:id', to: 'restaurants#show', as: :restaurant

# # CREATE
# get 'restaurants/new', to: 'restaurants#new'
# post 'restaurants', to: 'restaurants#create'

# # UPDATE
# get 'restaurants/:id/edit', to: 'restaurants#edit'
# patch 'restaurants/:id', to: 'restaurants#update'

# # DELETE
# delete 'restaurants/:id', to: 'restaurants#destroy'
