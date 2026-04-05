module Mutations
  class BaseMutation < GraphQL::Schema::Mutation
    include JwtAuthenticatable
  end
end
