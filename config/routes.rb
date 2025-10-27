Rottenpotatoes::Application.routes.draw do
  resources :movies
  resources :users
  # Add new routes here

  root to: redirect('/movies')
end
