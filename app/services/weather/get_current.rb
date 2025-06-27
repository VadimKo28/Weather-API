# frozen_string_literal: true

module Weather
  class GetCurrent < BaseRequest
    include Dry::Monads[:result]

    def call 
      response = super 

      if success?
        Success(response.body)
      else 
        Failure({ body: response.body, error_code: response.code })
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
  