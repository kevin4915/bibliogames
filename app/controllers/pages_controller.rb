class PagesController < ApplicationController
  skip_before_action :authenticate_user!, only: [:home]

  def home
    @platforms = Platform.order(:name)

    if params[:q].present?
      service = IgdbService.new
      @search_results = service.search(params[:q])
      @platforms_by_igdb_id = @platforms.index_by(&:igdb_id)
    end
  end
end
