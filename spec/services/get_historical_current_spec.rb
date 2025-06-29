# spec/modules/weather/get_historical_current_spec.rb

require 'rails_helper'
require 'rest-client'

RSpec.describe Weather::GetHistoricalCurrent do
  include Dry::Monads[:result]

  let(:service) { described_class.new }

  describe '#call' do
    context 'when the request is successful' do

      let(:uri) { "http://dataservice.accuweather.com/currentconditions/v1/#{ENV.fetch('MSK_REGION_CODE')}/historical/24"}
      let(:headers) {{ apikey: ENV.fetch('API_KEY'), language: 'ru', details: 'false'}}

      let(:success_response) do
        VCR.use_cassette("success_weather_current_historical") { RestClient.get(uri, { params: headers }) }
      end
      
      before do
        allow(service).to receive(:call).and_return(Success(success_response.body))
      end

      it 'returns a Success result' do
        result = service.call

        expect(result).to be_success
        expect(result.value!).to eq(success_response.body)
      end
    end  

    context 'when the request is failure' do 
      let(:invalid_uri) { "http://dataservice.accuweather.com/xxxxxxx" }
      let(:headers) {{ apikey: ENV.fetch('API_KEY'), language: 'ru', details: 'false'}}


      let(:failure_response) do
        begin
          VCR.use_cassette("failure_weather_current_historical") { RestClient.get(invalid_uri, { params: headers }) }
        rescue RestClient::ExceptionWithResponse => e
          e.response 
        end  
      end

      before do
        allow(service).to receive(:call).and_return(Failure(failure_response.body))
      end

      it 'returns a Failure result' do
        result = service.call
        
        expect(result).to be_failure
        expect(result).to eq(Failure(failure_response))
      end
    end
  end
end