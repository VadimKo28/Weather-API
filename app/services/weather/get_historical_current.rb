# frozen_string_literal: true

module Weather
  class GetHistoricalCurrent < BaseRequest
    CACHE_KEY = "historical_current:weather"

    def call 
      Rails.cache.fetch(CACHE_KEY, expires_in: 30.minutes) do
        prepare_data(super)
      end  
    end

    private 

    def uri 
      "http://dataservice.accuweather.com/currentconditions/v1/#{ENV.fetch('MSK_REGION_CODE')}/historical/24"
    end  

    def headers
      { apikey: ENV.fetch('API_KEY'), language: 'ru', details: 'false'}
    end

    def prepare_data(data)
      filtered_weather = Oj.load(data).map do |el|
        {
          time: el["LocalObservationDateTime"],
          weather: el["WeatherText"],
          temperature: el.dig("Temperature", "Metric","Value")
        }
      end
    end
  end
end