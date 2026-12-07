Rails.application.routes.draw do
  root "grandparents#index"

  resources :grandparents do
    resources :parents, shallow: true do
      resources :children, shallow: true
    end
  end

  # Allows viewing all parents or creating a standalone parent (since grandparent_id is optional)
  resources :parents, only: %i[index new create]
end
