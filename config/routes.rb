Rails.application.routes.draw do
  root "tasks#index"

  resources :tasks do
    # DELETE /tasks/:id/attachments/:attachment_id
    member do
      delete 'attachments/:attachment_id', to: 'tasks#purge_attachment', as: :purge_attachment
    end
  end

  # Health check (as you had)
  get "up" => "rails/health#show", as: :rails_health_check
end
