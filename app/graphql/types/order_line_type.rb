module Types
  class OrderLineType < Types::BaseObject
    field :product_id, Integer, null: false
    field :quantity, Integer, null: false
    field :price, Float, null: false
    field :datetime, String, null: true
  end
end
