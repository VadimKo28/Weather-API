Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  get "/weather/current", to: "weather#weather_current"
  get "/weather/historical", to: "weather#weather_historical"
end
