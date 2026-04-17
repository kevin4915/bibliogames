class PlatformsController < ApplicationController
  skip_before_action :authenticate_user!, only: [:show]
  GAMES_PER_PAGE = 48

  def show
    @platform = Platform.find(params[:id])
    @page = (params[:page] || 1).to_i
    @sort = params[:sort] || "popularite"
    offset = (@page - 1) * 48

    igdb_sort = @sort == "popularite" ? "rating_count desc" : "name asc"

    service = IgdbService.new
    @games = service.games_by_platform(@platform.igdb_id, limit: 48, offset: offset, sort: igdb_sort)
    @has_next = @games.size == 48

    if user_signed_in?
      igdb_ids = @games.map { |g| g["id"] }
      @collected_igdb_ids = current_user.games.where(igdb_id: igdb_ids).pluck(:igdb_id)
    else
      @collected_igdb_ids = []
    end
  end

  def edit
  @platform = Platform.find(params[:id])
  end

  def update
    @platform = Platform.find(params[:id])
    @platform.update!(logo: params[:platform][:logo])
    redirect_to root_path
  end
end
