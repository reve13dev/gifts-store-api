module Mutations
  class CreateProduct < Mutations::BaseMutation
    graphql_name "CreateProduct"

    argument :product_name, String, required: true
    argument :price, String, required: true
    argument :quantity, String, required: true
    argument :manufacturing_date, String, required: true
    argument :category_id, String, required: true

    field :product_name, String, null: true
    field :status, String, null: true
    field :error, String, null: true

    def resolve(product_name:, price:, quantity:, manufacturing_date:, category_id:)
      u = context[:current_user]
      return { product_name: nil, status: nil, error: "Unauthorized" } unless u
      return { product_name: nil, status: nil, error: "Forbidden" } unless u.is_admin?

      parsed = parse_attrs(product_name, price, quantity, manufacturing_date, category_id)
      return { product_name: nil, status: nil, error: "All fields are required" } unless parsed

      category = Category.find_by(id: parsed[:category_id])
      return { product_name: nil, status: nil, error: "Category does not exist" } unless category

      Product.create!(
        name: parsed[:product_name],
        price: parsed[:price],
        quantity: parsed[:quantity],
        manufacturing_date: parsed[:manufacturing_date],
        category_id: parsed[:category_id],
        is_deleted: false
      )
      { product_name: parsed[:product_name], status: "created", error: nil }
    end

    private

    def parse_attrs(product_name, price, quantity, manufacturing_date, category_id)
      return nil unless product_name.present? && price.present? && quantity.present? &&
                        manufacturing_date.present? && category_id.present?

      {
        product_name: product_name.to_s.strip,
        price: Float(price),
        quantity: Integer(quantity),
        manufacturing_date: Date.strptime(manufacturing_date.to_s, "%Y-%m-%d"),
        category_id: Integer(category_id)
      }
    rescue ArgumentError, TypeError
      nil
    end
  end
end
