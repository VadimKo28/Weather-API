class ApplicationController < ActionController::API
  def render_with_error(error)
    render json: { error: Oj.load(error[:body]).merge("error_code" => error[:error_code]) }, status: error[:error_code]
  end 
end
