class GraphqlController < ApplicationController
  def execute
    body = JSON.parse(request.body.read.presence || "{}")
    result = ::GrocerySchema.execute(
      body["query"],
      variables: body["variables"].presence || {},
      context: { current_user: current_user_from_token },
      operation_name: body["operationName"]
    )
    render json: result
  rescue JSON::ParserError
    render json: { errors: [{ message: "Invalid JSON" }] }, status: :bad_request
  end
end
