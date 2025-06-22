class WeatherController < ApplicationController
  def weather_current
    weather = Weather::GetCurrent.call

    render json: weather
  end
end
