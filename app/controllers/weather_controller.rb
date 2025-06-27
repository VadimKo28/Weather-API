# frozen_string_literal: true

class WeatherController < ApplicationController

  def weather_current
    result = Weather::GetCurrent.call
     
    if result.success?
      render json: result.value!, status: :ok
    else 
      render_with_error(result.failure)
    end
  end

  def weather_historical
    result = Weather::GetHistoricalCurrent.call
    
    if result.success?
      render json: result.value!, status: :ok
    else 
      render_with_error(result.failure)
    end
  end
end
