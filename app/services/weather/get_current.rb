
module Weather
  class GetCurrent < BaseRequest
    API_KEY = 'QFDkwbgDgNSb469I1vREO2VwpzVdbgAJ'.freeze
    MSK_REGION_CODE = 294021

    def uri
      "http://dataservice.accuweather.com/currentconditions/v1/#{MSK_REGION_CODE}"
    end

    def headers
      { apikey: API_KEY, language: 'ru', details: 'false'}
    end
  end
end 
  