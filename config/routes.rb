Rails.application.routes.draw do
  resources :jobs, only: [:index, :show, :new, :create]

  get "up" => "rails/health#show", as: :rails_health_check

  root "jobs#index"
end
