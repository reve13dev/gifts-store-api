module Types
  class MutationType < Types::BaseObject
    graphql_name "Mutation"

    field :login, mutation: Mutations::Login
    field :register, mutation: Mutations::Register
    field :update_me, mutation: Mutations::UpdateMe
    field :add_cart_item, mutation: Mutations::AddCartItem
    field :remove_cart_item, mutation: Mutations::RemoveCartItem
    field :checkout, mutation: Mutations::Checkout
    field :create_category, mutation: Mutations::CreateCategory
    field :update_category, mutation: Mutations::UpdateCategory
    field :delete_category, mutation: Mutations::DeleteCategory
    field :create_product, mutation: Mutations::CreateProduct
    field :update_product, mutation: Mutations::UpdateProduct
    field :delete_product, mutation: Mutations::DeleteProduct
  end
end
