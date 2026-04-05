module Mutations
  class DeleteCategory < Mutations::BaseMutation
    graphql_name "DeleteCategory"

    argument :id, ID, required: true

    field :status, String, null: true
    field :error, String, null: true

    def resolve(id:)
      u = context[:current_user]
      return { status: nil, error: "Unauthorized" } unless u
      return { status: nil, error: "Forbidden" } unless u.is_admin?

      c = Category.find_by(id: id)
      return { status: nil, error: "Category does not exist" } unless c

      c.products.find_each { |p| p.update!(is_deleted: true) }
      c.update!(is_deleted: true)
      { status: "deleted", error: nil }
    end
  end
end
