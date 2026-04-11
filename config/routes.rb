Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  resources :posts do
    resources :comments, only: [ :create, :destroy ]
    member do
      post :like
      delete :unlike
    end
  end

  resources :users, only: [ :show ] do
    member do
      post :follow
      delete :unfollow
    end
  end

  # Authenticated users go to feed, guests go to landing page
  authenticated :user do
    root "feed#index", as: :authenticated_root
  end
  root "home#index"

  get "feed", to: "feed#index", as: :feed
  get "explore", to: "posts#index", as: :explore

  mount RailsVitals::Engine, at: "/rails_vitals"
end
