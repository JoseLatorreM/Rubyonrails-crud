Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Namespace para el panel administrativo
  namespace :admin do
    root "dashboard#index"
    
    # Mantenedor de torneos
    resources :tournaments do
      member do
        patch :start
        patch :finish
      end
    end
    
    resources :teams
    resources :players
    
    resources :matches do
      member do
        patch :start_match
        patch :finish_match
      end
    end
    
    resources :goals, only: [:create, :destroy]
  end

  # Rutas públicas de torneos para clientes
  resources :tournaments, only: [:index, :show] do
    member do
      get :bracket
    end
  end
  
  # Defines the root path route ("/")
  root "home#index"
end
