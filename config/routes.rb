Rails.application.routes.draw do
  resources :ratings, only: [:index] do
    member do
      post :upvote
      post :downvote
    end
  end
  resources :scores, only: [:index, :create]
  
  # Redirect old static index.html to real root
  get '/index.html', to: redirect('/')
  
  resources :patch_notes, only: [:index]
  get "pages/index"
  get "/support", to: "pages#support"
  get "/contact", to: "pages#contact"
  get "/eula", to: "pages#eula"
  get "/privacy", to: "pages#privacy"
  get "/terms", to: "pages#terms"
  get "/cookies", to: "pages#cookies_page"
  # Authentication routes
  get '/login', to: 'sessions#new'
  post '/login', to: 'sessions#create'
  delete '/logout', to: 'sessions#destroy'

  # Dashboard
  get '/dashboard', to: 'dashboard#index'

  # Game management
  resources :games

  # Site settings
  resource :settings, only: [:edit, :update]

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root "pages#index"
end
