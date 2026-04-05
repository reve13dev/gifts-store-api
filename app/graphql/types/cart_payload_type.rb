module Types
  class CartPayloadType < Types::BaseObject
    field :items, [Types::CartLineType], null: false
    field :total, Float, null: false
  end
end
