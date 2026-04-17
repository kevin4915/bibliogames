class IgdbService
  BASE_URL = "https://api.igdb.com/v4"

  def initialize
    @client_id = ENV["IGDB_CLIENT_ID"]
    @access_token = fetch_token
  end

  def platforms
    post("/platforms", "fields id,name,platform_logo.url; limit 200; sort generation asc;")
  end

  def games_by_platform(igdb_platform_id, limit: 48, offset: 0, sort: "name asc")
    post("/games", "fields id,name,cover.url; where platforms = [#{igdb_platform_id}] & (rating_count > 0 | total_rating_count > 0); limit #{limit}; offset #{offset}; sort #{sort};")
  end

  def search(query)
    # D'abord les jeux populaires
    results = post("/games", "fields id,name,cover.url,platforms.name; search \"#{query}\"; where rating_count > 0; limit 20;")

    # Si pas de résultats, on cherche sans filtre
    if results.empty?
      results = post("/games", "fields id,name,cover.url,platforms.name; search \"#{query}\"; limit 20;")
    end

    results
  end

  def platforms_by_ids(ids)
    post("/platforms", "fields id,name,platform_logo.url; where id = (#{ids.join(',')}); limit 50;")
  end

  def games_count_by_platform(igdb_platform_id)
    result = post("/games/count", "where platforms = [#{igdb_platform_id}] & (rating_count > 0 | total_rating_count > 0);")
    result["count"] || 0
  end

  def autocomplete(query)
    post("/games", "fields id,name; search \"#{query}\"; where rating_count > 0; limit 8;")
  end

  def game_details(igdb_id)
    result = post("/games", "fields name,cover.url,summary,storyline,rating,aggregated_rating,first_release_date,platforms.name,genres.name,screenshots.url; where id = #{igdb_id};")
    result.first
  end

  private

  def fetch_token
    response = HTTParty.post(
      "https://id.twitch.tv/oauth2/token",
      query: {
        client_id: @client_id,
        client_secret: ENV["IGDB_CLIENT_SECRET"],
        grant_type: "client_credentials"
      }
    )
    response["access_token"]
  end

  def post(endpoint, body)
    HTTParty.post(
      "#{BASE_URL}#{endpoint}",
      headers: {
        "Client-ID" => @client_id,
        "Authorization" => "Bearer #{@access_token}",
        "Content-Type" => "text/plain"
      },
      body: body
    )
  end
end
