Rails.application.routes.draw do
  root "grandparents#index"

  resources :parents, only: [ :index, :new, :create ]
  resources :children, only: [ :index, :new, :create ]

  resources :grandparents do
    resources :parents, shallow: true do
      resources :children, shallow: true
    end
  end
end
