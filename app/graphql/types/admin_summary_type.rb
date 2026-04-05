module Types
  class AdminSummaryType < Types::BaseObject
    field :categories, [Types::CategoryType], null: false

    def categories
      object[:categories]
    end
  end
end
