require 'rest-client'

module Weather
  class BaseRequest < ApplicationService
    attr_accessor :response

    # CACHE_KEY = "cache:#{self.class.name}"

    def initialize 
      @response = nil
    end

    def call
      begin 
        @response = RestClient.get(uri, { params: headers })
      rescue RestClient::ExceptionWithResponse => e
        @response = e.response
      end
    end

    private

    def success?
      response.code == 200
    end

    def uri
      raise NotImplementedError
    end

    def headers
      raise NotImplementedError
    end
  end
end 
