class CollectedGamesController < ApplicationController
  def create
    platform = Platform.find_by(id: params[:platform_igdb_id] || params[:platform_id])

    game = Game.find_by(igdb_id: params[:igdb_id])

    if game.nil?
      game = Game.create!(
        igdb_id: params[:igdb_id],
        title: params[:title],
        platform: platform,
        cover_url: params[:cover_url].presence
      )
    elsif game.platform.nil? && platform.present?
      game.update!(platform: platform)
    end

    if game.cover_url.blank? && params[:cover_url].present?
      game.update!(cover_url: params[:cover_url])
    end

    current_user.collected_games.find_or_create_by!(game: game)
    redirect_back fallback_location: root_path
  end

  def destroy
    collected_game = current_user.collected_games.find(params[:id])
    collected_game.destroy
    redirect_back fallback_location: root_path
  end
end
