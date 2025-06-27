require 'rest-client'

module Weather
  class BaseRequest < ApplicationService
    attr_accessor :response

    def initialize 
      @response = nil
    end

    def call
      begin 
        cache_key = "#{self.class.name}:cached"

        @response = Rails.cache.fetch(cache_key, expires_in: 30.minutes) do 
          response_object = RestClient.get(uri, { params: headers })

          ResponseObject.create!(
            resourse_name: self.class.name,
            body: response_object.body,
            code: response_object.code
          )
        end
      rescue RestClient::ExceptionWithResponse => e
        @response = e.response
      end
    end

    private

    def success?
      response.code == "200"
    end

    def uri
      raise NotImplementedError
    end

    def headers
      raise NotImplementedError
    end
  end
end 
