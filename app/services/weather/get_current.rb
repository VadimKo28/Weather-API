
module Weather
  class GetCurrent < BaseRequest
    def uri
      "http://dataservice.accuweather.com/currentconditions/v1/#{ENV.fetch('MSK_REGION_CODE')}"
    end

    def headers
      { apikey: ENV.fetch('API_KEY'), language: 'ru', details: 'false'}
    end
  end
end 
  