require 'swagger_helper'

RSpec.describe 'WeatherController', type: :request do
  include Dry::Monads[:result]

  describe 'Weather API' do
    path '/weather/historical' do
      get 'get statistics about historical weather'  do
        tags 'Historical weather'
        produces 'application/json'

        context 'when success response' do
          let(:result) do
            [
              {
                "time" => "2025-06-30T12:02:00+03:00",
                "weather" => "Дождь",
                "temperature" => 12.2
              },
              {
                "time" => "2025-06-30T10:55:00+03:00",
                "weather" => "Дождь",
                "temperature" => 11.1
              },
              {
                "time" => "2025-06-30T09:57:00+03:00",
                "weather" => "Дождь",
                "temperature" => 11.1
              }
            ]
          end

          response(200, 'successful') do
            schema type: :array,
              items: { type: :object,
                properties: {
                  time: { type: :string, format: 'date-time' },
                  weather: { type: :string },
                  temperature: { type: :number }
                },
                required: [ 'time', 'weather', 'temperature' ]
              }

            before do
              allow(Weather::GetHistoricalCurrent).to receive(:call).and_return(Success(result))
            end

            run_test!
          end
        end

        context 'when failure response' do
          let(:failure_result) do
            {
              body:
                "{\"fault\":{\"faultstring\": \"xxxx\"}}",
              error_code: 404
            }
          end

          response(404, 'failure') do
            before do
              allow(Weather::GetHistoricalCurrent).to receive(:call).and_return(Failure(failure_result))
            end

            run_test!
          end
        end
      end
    end
  end
end
