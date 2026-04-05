module Mutations
  class UpdateCategory < Mutations::BaseMutation
    graphql_name "UpdateCategory"

    argument :id, ID, required: true
    argument :c_name, String, required: true

    field :category_name, String, null: true
    field :status, String, null: true
    field :error, String, null: true

    def resolve(id:, c_name:)
      u = context[:current_user]
      return { category_name: nil, status: nil, error: "Unauthorized" } unless u
      return { category_name: nil, status: nil, error: "Forbidden" } unless u.is_admin?

      c = Category.find_by(id: id, is_deleted: false)
      return { category_name: nil, status: nil, error: "Category does not exist" } unless c

      name = c_name.to_s.strip
      return { category_name: nil, status: nil, error: "Category name is required" } if name.blank?

      c.update!(name: name)
      { category_name: c.name, status: "updated", error: nil }
    end
  end
end
