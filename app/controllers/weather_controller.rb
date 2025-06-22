class WeatherController < ApplicationController
  def weather_current
    weather = Weather::GetCurrent.call

    render json: weather
  end

  def weather_historical
    weather = Weather::GetHistoricalCurrent.call

    render json: weather
  end
end
