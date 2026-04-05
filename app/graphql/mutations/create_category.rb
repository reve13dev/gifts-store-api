module Mutations
  class CreateCategory < Mutations::BaseMutation
    graphql_name "CreateCategory"

    argument :c_name, String, required: true

    field :category_name, String, null: true
    field :status, String, null: true
    field :error, String, null: true

    def resolve(c_name:)
      u = context[:current_user]
      return { category_name: nil, status: nil, error: "Unauthorized" } unless u
      return { category_name: nil, status: nil, error: "Forbidden" } unless u.is_admin?

      name = c_name.to_s.strip
      return { category_name: nil, status: nil, error: "Category name is required" } if name.blank?

      existing = Category.find_by(name: name)
      if existing
        if existing.is_deleted
          existing.update!(is_deleted: false)
          return { category_name: name, status: "created", error: nil }
        end
        return { category_name: nil, status: nil, error: "Category already exists" }
      end

      c = Category.create!(name: name, is_deleted: false)
      { category_name: c.name, status: "created", error: nil }
    end
  end
end
