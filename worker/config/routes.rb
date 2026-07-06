Rails.application.routes.draw do
  get "/health", to: "status#health"
  root "status#show"
end
