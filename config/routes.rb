Rails.application.routes.draw do
  devise_for :users
  resources :users, only: [:show]

  resources :tweets do
    resources :comments, only: [:create]
  end

  resources :perfumes

  root "tweets#index"
end

Rails.application.routes.draw do
  resources :mangas, only: [:index, :show] do
    resources :tweets, only: [:index, :new, :create]
  end

  resources :tweets # 既存の show / edit / update / destroy を維持する場合
end

Rails.application.routes.draw do
  resources :mangas, only: [:index, :show] do
    resources :tweets, only: [:index, :new, :create]
  end

  resources :tweets
end

Rails.application.routes.draw do
  get "about", to: "pages#about", as: :about

  resources :mangas, only: [:index, :show] do
    resources :tweets, only: [:index, :new, :create]
  end

  resources :tweets
end