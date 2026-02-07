# config/routes.rb
Rails.application.routes.draw do
  root 'eggs#index'
  resources :eggs, only: [:new, :create]
end