module Mutations
  class DeleteProduct < Mutations::BaseMutation
    graphql_name "DeleteProduct"

    argument :id, ID, required: true

    field :status, String, null: true
    field :error, String, null: true

    def resolve(id:)
      u = context[:current_user]
      return { status: nil, error: "Unauthorized" } unless u
      return { status: nil, error: "Forbidden" } unless u.is_admin?

      product = Product.find_by(id: id)
      return { status: nil, error: "Product does not exist" } unless product

      product.update!(is_deleted: true)
      { status: "deleted", error: nil }
    end
  end
end
