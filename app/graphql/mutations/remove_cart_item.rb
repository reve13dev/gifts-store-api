module Mutations
  class RemoveCartItem < Mutations::BaseMutation
    graphql_name "RemoveCartItem"

    argument :product_id, Integer, required: true

    field :ok, Boolean, null: false
    field :error, String, null: true

    def resolve(product_id:)
      current_user = context[:current_user]
      return { ok: false, error: "Unauthorized" } unless current_user

      line = Cart.find_by(user_id: current_user.id, product_id: product_id)
      return { ok: false, error: "Not in cart" } unless line

      line.destroy!
      { ok: true, error: nil }
    end
  end
end
