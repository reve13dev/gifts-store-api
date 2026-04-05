module Types
  class ProductType < Types::BaseObject
    field :id, ID, null: false
    field :name, String, null: false
    field :price, Float, null: false
    field :quantity, Integer, null: false
    field :manufacturing_date, String, null: true
    field :category_id, Integer, null: false

    def manufacturing_date
      object.manufacturing_date&.strftime("%Y-%m-%d")
    end
  end
end
