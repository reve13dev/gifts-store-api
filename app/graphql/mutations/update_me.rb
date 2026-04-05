module Mutations
  class UpdateMe < Mutations::BaseMutation
    graphql_name "UpdateMe"

    argument :username, String, required: true
    argument :password, String, required: true
    argument :current_password, String, required: true
    argument :name, String, required: false

    field :user, Types::UserType, null: true
    field :error, String, null: true

    def resolve(username:, password:, current_password:, name: nil)
      current_user = context[:current_user]
      return { user: nil, error: "Unauthorized" } unless current_user

      unless username.present? && password.present? && current_password.present?
        return { user: nil, error: "username, password, current_password required" }
      end

      unless current_user.authenticate(current_password)
        return { user: nil, error: "Invalid current password" }
      end

      if User.where.not(id: current_user.id).exists?(username: username)
        return { user: nil, error: "Username taken" }
      end

      current_user.username = username
      current_user.name = name
      current_user.password = password
      if current_user.save
        { user: current_user, error: nil }
      else
        { user: nil, error: current_user.errors.full_messages.join(", ") }
      end
    end
  end
end
