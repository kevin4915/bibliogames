class CollectionController < ApplicationController
  def index
    @page_title = "Ma collection"
    platform_ids = current_user.games.pluck(:platform_id).uniq.compact
    @platforms = Platform.where(id: platform_ids).order(:name)
  end

  def show
    @platform = Platform.find(params[:platform_id])
    @page_title = "#{@platform.name} | Ma collection"
    @collected_games = current_user.collected_games
                                   .joins(:game)
                                   .where(games: { platform_id: @platform.id })
                                   .includes(:game)
                                   .order("games.title asc")
  end
end
