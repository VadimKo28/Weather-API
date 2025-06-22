require 'rest-client'

module Weather
  class BaseRequest < ApplicationService
    def call 
      RestClient.get(uri, { params: headers })
    end

    private

    def uri
      raise NotImplementedError
    end

    def headers
      raise NotImplementedError
    end
  end
end 
