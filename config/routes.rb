Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  scope "/api" do
    post "graphql", to: "graphql#execute"
  end
end
