namespace :platforms do
  desc "Met à jour le nombre de jeux par plateforme"
  task update_games_count: :environment do
    service = IgdbService.new
    Platform.all.each do |platform|
      count = service.games_count_by_platform(platform.igdb_id)
      platform.update!(games_count: count)
      puts "#{platform.name} : #{count} jeux ✓"
    end
  end
end
