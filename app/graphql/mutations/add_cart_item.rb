module Mutations
  class AddCartItem < Mutations::BaseMutation
    graphql_name "AddCartItem"

    argument :product_id, Integer, required: true
    argument :quantity, Integer, required: true

    field :ok, Boolean, null: false
    field :error, String, null: true

    def resolve(product_id:, quantity:)
      current_user = context[:current_user]
      return { ok: false, error: "Unauthorized" } unless current_user

      if quantity <= 0
        return { ok: false, error: "quantity must be positive" }
      end

      product = Product.find_by(id: product_id)
      if product.nil? || product.is_deleted
        return { ok: false, error: "Product not found" }
      end

      if product.quantity < quantity
        return { ok: false, error: "Insufficient stock" }
      end

      line = Cart.find_or_initialize_by(user_id: current_user.id, product_id: product.id)
      if line.persisted?
        if line.quantity + quantity > product.quantity
          return { ok: false, error: "Insufficient stock" }
        end
        line.quantity += quantity
      else
        line.quantity = quantity
      end
      line.save!
      { ok: true, error: nil }
    end
  end
end
