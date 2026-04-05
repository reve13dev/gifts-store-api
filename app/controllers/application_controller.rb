class ApplicationController < ActionController::API
  include JwtAuthenticatable

  def current_user
    @current_user
  end
end
