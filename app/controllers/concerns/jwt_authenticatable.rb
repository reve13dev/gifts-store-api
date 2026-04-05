module JwtAuthenticatable
  extend ActiveSupport::Concern

  def jwt_secret
    ENV.fetch("JWT_SECRET_KEY", Rails.application.secret_key_base)
  end

  def encode_access_token(user)
    exp = Time.now.to_i + ENV.fetch("JWT_ACCESS_TOKEN_EXPIRES", "86400").to_i
    JWT.encode({ sub: user.id, exp: exp }, jwt_secret, "HS256")
  end

  def current_user_from_token
    header = request.headers["Authorization"]
    return nil unless header&.start_with?("Bearer ")

    token = header.split(" ", 2).last
    payload = JWT.decode(token, jwt_secret, true, { algorithm: "HS256" }).first
    User.find_by(id: payload["sub"])
  rescue JWT::DecodeError, JWT::ExpiredSignature
    nil
  end

  def authenticate_user!
    @current_user = current_user_from_token
    render json: { error: "Unauthorized" }, status: :unauthorized unless @current_user
  end

  def authenticate_admin!
    authenticate_user!
    return if performed?

    unless @current_user.is_admin?
      render json: { error: "Forbidden" }, status: :forbidden
    end
  end
end
