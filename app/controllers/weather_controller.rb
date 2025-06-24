# frozen_string_literal: true

class WeatherController < ApplicationController
  def weather_current
    Weather::GetCurrent.call

    key = "current:weather"

    render json: cached_data(key)
  end

  def weather_historical
    Weather::GetHistoricalCurrent.call

    key = "historical_current:weather"
    
    render json: cached_data(key)    
  end
end
