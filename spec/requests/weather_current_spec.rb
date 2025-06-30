require 'swagger_helper'

RSpec.describe 'WeatherController', type: :request do
  include Dry::Monads[:result]

  describe 'Weather API' do
    path '/weather/current' do
      get 'get statistics about current weather' do
        tags 'Current weather'
        produces 'application/json'

        context 'when success response' do
          let(:success_result) do
            {
              "LocalObservationDateTime" => "2025-06-29T20:46:00+03:00",
              "WeatherText" => "Небольшая облачность",
              "Temperature" => {
                "Metric" => {
                  "Value" => 15,
                  "Unit" => "C",
                  "UnitType" => 17
                },
                "Imperial" => {
                  "Value" => 59,
                  "Unit" => "F",
                  "UnitType" => 18
                }
              }
            }
          end

          response(200, 'successful') do
            schema type: :object,
              properties: {
                LocalObservationDateTime: { type: :string, format: 'date-time' },
                WeatherText: { type: :string },
                Temperature: {
                  type: :object,
                  properties: {
                    Metric: {
                      type: :object,
                      properties: {
                        Value: { type: :number },
                        Unit: { type: :string },
                        UnitType: { type: :integer }
                      },
                      required: [ 'Value', 'Unit', 'UnitType' ]
                    },
                    Imperial: {
                      type: :object,
                      properties: {
                        Value: { type: :number },
                        Unit: { type: :string },
                        UnitType: { type: :integer }
                      },
                      required: [ 'Value', 'Unit', 'UnitType' ]
                    }
                  },
                  required: [ 'Metric', 'Imperial' ]
                }
              },
            required: [ 'LocalObservationDateTime', 'WeatherText', 'Temperature' ]

            before do
              allow(Weather::GetCurrent).to receive(:call).and_return(Success(success_result))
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
              allow(Weather::GetCurrent).to receive(:call).and_return(Failure(failure_result))
            end

            run_test!
          end
        end
      end
    end
  end
end
