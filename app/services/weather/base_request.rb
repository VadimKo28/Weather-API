require "rest-client"

module Weather
  class BaseRequest < ApplicationService
    attr_accessor :response

    def call
      begin
        cache_key = "#{self.class.name}:cached"

        @response = Rails.cache.fetch(cache_key, expires_in: 30.minutes) do
          client = RestClient.get(uri, { params: headers })

          ResponseObject.create!(
            resourse_name: self.class.name,
            body: client.body,
            code: client.code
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
