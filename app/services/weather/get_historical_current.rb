# frozen_string_literal: true

module Weather
  class GetHistoricalCurrent < BaseRequest
    include Dry::Monads[:result]

    def call 
      response = super

      debugger
      if success?
        Success(prepare_data(response.body))
      else 
        Failure({ body: response.body, error_code: response.code } )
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
          temperature: el.dig("Temperature", "Metric", "Value")
        }
      end
    end
  end
end