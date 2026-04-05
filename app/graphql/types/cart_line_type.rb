module Types
  class CartLineType < Types::BaseObject
    field :product_id, Integer, null: false
    field :name, String, null: false
    field :quantity, Integer, null: false
    field :unit_price, Float, null: false
    field :line_total, Float, null: false
  end
end
