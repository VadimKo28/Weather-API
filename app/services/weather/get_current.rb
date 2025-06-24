# frozen_string_literal: true

module Weather
  class GetCurrent < BaseRequest
    CACHE_KEY = "current:weather"

    def call
      Rails.cache.fetch(CACHE_KEY, expires_in: 30.minutes) do
        request = super; request.body
      end  
    end

    private

    def uri
      "http://dataservice.accuweather.com/currentconditions/v1/#{ENV.fetch('MSK_REGION_CODE')}"
    end

    def headers
      { apikey: ENV.fetch('API_KEY'), language: 'ru', details: 'false'}
    end
  end
end 
  