Rails.application.routes.draw do
  root "grandparents#index"

  resources :grandparents do
    resources :parents, shallow: true do
      resources :children, shallow: true
    end
  end

  resources :parents, only: [ :index, :new, :create ]
end
