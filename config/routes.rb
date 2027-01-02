Rails.application.routes.draw do
  get "catalog/hello"
  root 'catalog#index'
  
  resources :catalog, only: [:index] do
    collection do
      get 'navigate' # Pour creuser dans l'arborescence
      get 'edit_node' # Formulaire pour ajouter time_signature / key_signature
      patch 'update_node' # Enregistre les modifications dans le YAML
      post 'generate_lilypond' # Crée le fichier .ly et prépare Frescobaldi
    end
  end
  resources :passage_blocs_lies
  resources :oeuvres_passages
  resources :catalogue_blocs
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "catalogue_blocs#index"
end
