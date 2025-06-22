module Weather
  class GetHistoricalCurrent < BaseRequest

    def call 
      prepare_data(super)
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