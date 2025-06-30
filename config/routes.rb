Rails.application.routes.draw do
  mount Rswag::Ui::Engine => "/api-docs"
  mount Rswag::Api::Engine => "/api-docs"

  get "up" => "rails/health#show", as: :rails_health_check
  get "/weather/current", to: "weather#weather_current"
  get "/weather/historical", to: "weather#weather_historical"
end
