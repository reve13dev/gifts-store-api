module Mutations
  class Register < GraphQL::Schema::Mutation
    include JwtAuthenticatable

    graphql_name "Register"

    argument :username, String, required: true
    argument :password, String, required: true
    argument :name, String, required: false

    field :access_token, String, null: true
    field :user, Types::UserType, null: true
    field :error, String, null: true

    def resolve(username:, password:, name: nil)
      if User.exists?(username: username)
        return { access_token: nil, user: nil, error: "Username already exists" }
      end

      user = User.new(username: username, password: password, name: name)
      if user.save
        { access_token: encode_access_token(user), user: user, error: nil }
      else
        { access_token: nil, user: nil, error: user.errors.full_messages.join(", ") }
      end
    end
  end
end
