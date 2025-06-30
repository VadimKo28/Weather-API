RSpec.shared_examples 'weather_failure_response' do |api_resource|
    let(:failure_result) do
    {
      body: "{\"fault\":{\"faultstring\": \"xxxx\"}}",
      error_code: 404
    }
  end

  before do
    allow(api_resource).to receive(:call).and_return(Failure(failure_result))
  end

  response(404, 'failure') do
    run_test!
  end
end
