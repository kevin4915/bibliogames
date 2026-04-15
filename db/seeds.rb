service = IgdbService.new

# IDs IGDB des consoles principales
platform_ids = [
  18,   # NES
  19,   # SNES
  4,    # N64
  21,   # GameCube
  5,    # Wii
  41,   # Wii U
  130,  # Nintendo Switch
  508,  # Nintendo Switch 2
  24,   # Game Boy
  33,   # Game Boy Color
  22,   # Game Boy Advance
  11,   # Nintendo DS
  37,   # Nintendo 3DS
  7,    # PS1
  8,    # PS2
  9,    # PS3
  48,   # PS4
  167,  # PS5
  38,   # PSP
  46,   # PS Vita
  32,   # Sega Saturn
  29,   # Mega Drive / Genesis
  23,   # Dreamcast
  11,   # Xbox
  12,   # Xbox 360
  49,   # Xbox One
  169,  # Xbox Series X
]

puts "Récupération des plateformes IGDB..."

response = service.platforms_by_ids(platform_ids)

response.each do |p|
  platform = Platform.find_or_create_by(igdb_id: p["id"]) do |pl|
    pl.name = p["name"]
    pl.cover_url = p["platform_logo"] ? "https:#{p["platform_logo"]["url"]}" : nil
  end
  puts "#{platform.name} ✓"
end

puts "Done ! #{Platform.count} plateformes en base."
