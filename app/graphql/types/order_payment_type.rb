module Types
  class OrderPaymentType < Types::BaseObject
    field :payment_id, Integer, null: false
    field :amount, Float, null: false
    field :payment_date_time, String, null: true
    field :orders, [Types::OrderLineType], null: false
  end
end
