class PagesController < ApplicationController
  skip_before_action :authenticate_user!, only: [:home]

  def home
    @platforms = Platform.order(:release_order)
    @platforms_by_manufacturer = @platforms.group_by(&:manufacturer)

    if params[:q].present?
      service = IgdbService.new
      @search_results = service.search(params[:q])
      @platforms_by_igdb_id = @platforms.index_by(&:igdb_id)

      if user_signed_in?
        igdb_ids = @search_results.map { |g| g["id"] }
        @collected_igdb_ids = current_user.games.where(igdb_id: igdb_ids).pluck(:igdb_id)
      else
        @collected_igdb_ids = []
      end
    end
  end
end
