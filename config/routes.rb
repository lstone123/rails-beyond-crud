Rails.application.routes.draw do
  resources :restaurants do
    # add all our additional restaurants/?? routes in here!
    collection do # allows us to add new paths on top of the index path (aka '/restaurants')
      get :top # get 'restaurants/top', to: 'restaurants#top'
    end

    member do # allows us to add new paths on top of the show path (aka 'restaurants/:id')
      get :chef # get 'restaurants/:id/chef', to: 'restaurants#chef'
    end

    resources :reviews, only: [:new, :create]
    # get '/restaurants/:restaurant_id/reviews/new', to: 'reviews#new'
    # post 'restaurants/:restaurant_id/reviews', to: 'reviews#create'
  end

  resources :reviews, only: :destroy # this doesn't need to be nested as we can find the review by it's id, and can find the restaurant from the review

  # CRUD RECAP
  # READ (ALL)
  # get 'restaurants', to: 'restaurants#index'

  ######## collection:
  # get 'restaurants/top', to: 'restaurants#top'

  # READ (ONE)
  # get 'restaurants/:id', to: 'restaurants#show', as: :restaurant

  ####### member:
  # get 'restaurants/:id/chef', to: 'restaurants#chef'

  # CREATE
  # get 'restaurants/new', to: 'restaurants#new'
  # post 'restaurants', to: 'restaurants#create'

  # UPDATE
  # get 'restaurants/:id/edit', to: 'restaurants#edit'
  # patch 'restaurants/:id', to: 'restaurants#update'

  # DELETE
  # delete 'restaurants/:id', to: 'restaurants#destroy'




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
