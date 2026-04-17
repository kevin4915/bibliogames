class GamesController < ApplicationController
  skip_before_action :authenticate_user!

  def show
    @game_record = Game.find(params[:id])
    service = IgdbService.new
    @game = service.game_details(@game_record.igdb_id)
    @page_title = @game_record.title
    @collected_game = user_signed_in? ? current_user.collected_games.find_by(game: @game_record) : nil
  end

  def show_by_igdb
    platform = Platform.find(params[:platform_id])
    @game_record = Game.find_or_create_by(igdb_id: params[:igdb_id].to_i) do |g|
      g.title = params[:title] || "Inconnu"
      g.platform = platform
    end
    service = IgdbService.new
    @game = service.game_details(@game_record.igdb_id)
    @page_title = @game["name"] rescue @game_record.title
    if @game && @game_record.title == "Inconnu"
      @game_record.update(title: @game["name"], cover_url: @game.dig("cover", "url") ? "https:#{@game["cover"]["url"].gsub('t_thumb', 't_cover_big')}" : nil)
    end
    @collected_game = user_signed_in? ? current_user.collected_games.find_by(game: @game_record) : nil
    render :show
  end

  def show_from_search
    @game_record = Game.find_by(igdb_id: params[:igdb_id].to_i)

    if @game_record && @game_record.platform.present?
      redirect_to platform_game_path(@game_record.platform, @game_record.igdb_id, title: @game_record.title)
    else
      if @game_record.nil?
        @game_record = Game.new(igdb_id: params[:igdb_id].to_i, title: params[:title] || "Inconnu")
      end
      service = IgdbService.new
      @game = service.game_details(params[:igdb_id].to_i)
      @game_record.title = @game["name"] if @game && @game_record.title == "Inconnu"
      @collected_game = user_signed_in? ? current_user.collected_games.find_by(game: @game_record) : nil
      @page_title = @game_record.title
      render :show
    end
  end
end
