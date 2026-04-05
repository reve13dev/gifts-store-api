module Mutations
  class Checkout < Mutations::BaseMutation
    graphql_name "Checkout"

    field :status, String, null: true
    field :error, String, null: true

    def resolve
      current_user = context[:current_user]
      return { status: nil, error: "Unauthorized" } unless current_user

      ok, err = CheckoutService.place!(current_user)
      if ok
        { status: "ordered", error: nil }
      else
        { status: nil, error: err }
      end
    end
  end
end
