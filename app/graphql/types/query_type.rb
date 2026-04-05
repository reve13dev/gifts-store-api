module Types
  class QueryType < Types::BaseObject
    graphql_name "Query"

    field :me, Types::UserType, null: true

    field :shop_categories, [Types::CategoryType], null: false
    field :shop_products, [Types::ProductType], null: false do
      argument :basis, String, required: false
      argument :search, String, required: false
    end

    field :cart, Types::CartPayloadType, null: false
    field :orders, [Types::OrderPaymentType], null: false

    field :admin_summary, Types::AdminSummaryType, null: false
    field :admin_category_map, GraphQL::Types::JSON, null: false
    field :admin_products, [Types::ProductType], null: false

    def me
      context[:current_user]
    end

    def shop_categories
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Unauthorized" unless user

      Category.where(is_deleted: false)
    end

    def shop_products(basis: nil, search: nil)
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Unauthorized" unless user

      scope = Product.where(is_deleted: false)
      if basis.present? && search.present?
        case basis
        when "category"
          esc = ActiveRecord::Base.sanitize_sql_like(search)
          ids = Category.where("name LIKE ?", "%#{esc}%").where(is_deleted: false).pluck(:id)
          return [] if ids.empty?

          scope = scope.where(category_id: ids)
        when "name"
          esc = ActiveRecord::Base.sanitize_sql_like(search)
          scope = scope.where("name LIKE ?", "%#{esc}%")
        when "price"
          scope = scope.where("price <= ?", search.to_f)
        when "availability"
          scope = scope.where("quantity > 0")
        end
      end
      scope
    end

    def cart
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Unauthorized" unless user

      lines = Cart.includes(:product).where(user_id: user.id)
      items = []
      total = 0.0
      lines.each do |line|
        sub = line.product.price * line.quantity
        total += sub
        items << {
          product_id: line.product_id,
          name: line.product.name,
          quantity: line.quantity,
          unit_price: line.product.price,
          line_total: sub
        }
      end
      { items: items, total: total }
    end

    def orders
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Unauthorized" unless user

      payments = Payment.where(user_id: user.id).order(id: :desc)
      payments.map do |pay|
        {
          payment_id: pay.id,
          amount: pay.amount,
          payment_date_time: pay.payment_date_time&.iso8601,
          orders: pay.orders.map do |o|
            {
              product_id: o.product_id,
              quantity: o.quantity,
              price: o.price,
              datetime: o.ordered_at
            }
          end
        }
      end
    end

    def admin_summary
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Unauthorized" unless user
      raise GraphQL::ExecutionError, "Forbidden" unless user.is_admin?

      cats = Category.where(is_deleted: false)
      { categories: cats }
    end

    def admin_category_map
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Unauthorized" unless user
      raise GraphQL::ExecutionError, "Forbidden" unless user.is_admin?

      Category.where(is_deleted: false).each_with_object({}) { |c, h| h[c.id.to_s] = c.name }
    end

    def admin_products
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Unauthorized" unless user
      raise GraphQL::ExecutionError, "Forbidden" unless user.is_admin?

      Product.where(is_deleted: false).order(:id)
    end
  end
end
