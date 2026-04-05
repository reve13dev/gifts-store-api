module Mutations
  class Login < GraphQL::Schema::Mutation
    include JwtAuthenticatable

    graphql_name "Login"

    argument :username, String, required: true
    argument :password, String, required: true

    field :access_token, String, null: true
    field :user, Types::UserType, null: true
    field :error, String, null: true

    def resolve(username:, password:)
      user = User.find_by(username: username)
      if user&.authenticate(password)
        { access_token: encode_access_token(user), user: user, error: nil }
      else
        { access_token: nil, user: nil, error: "Invalid credentials" }
      end
    end
  end
end
