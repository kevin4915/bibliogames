class SearchController < ApplicationController
  skip_before_action :authenticate_user!

  def autocomplete
    if params[:q].present? && params[:q].length >= 2
      service = IgdbService.new
      results = service.autocomplete(params[:q])
      render json: results.map { |g| { id: g["id"], name: g["name"] } }
    else
      render json: []
    end
  end
end
