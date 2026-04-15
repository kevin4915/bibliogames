service = IgdbService.new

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

puts "Mise à jour des métadonnées..."

{
  "Nintendo Entertainment System" => { manufacturer: "Nintendo", logo_filename: "nes.png",      release_order: 1  },
  "Game Boy"                       => { manufacturer: "Nintendo", logo_filename: "gb.png",       release_order: 2  },
  "Sega Mega Drive/Genesis"        => { manufacturer: "Sega",     logo_filename: "genesis.png",  release_order: 3  },
  "Super Nintendo Entertainment System" => { manufacturer: "Nintendo", logo_filename: "snes.png", release_order: 4 },
  "Sega Saturn"                    => { manufacturer: "Sega",     logo_filename: "saturn.png",   release_order: 5  },
  "PlayStation"                    => { manufacturer: "Sony",     logo_filename: "ps1.png",      release_order: 6  },
  "Nintendo 64"                    => { manufacturer: "Nintendo", logo_filename: "n64.png",      release_order: 7  },
  "Game Boy Color"                 => { manufacturer: "Nintendo", logo_filename: "gbc.png",      release_order: 8  },
  "Dreamcast"                      => { manufacturer: "Sega",     logo_filename: "dreamcast.png",release_order: 9  },
  "PlayStation 2"                  => { manufacturer: "Sony",     logo_filename: "ps2.png",      release_order: 10 },
  "Game Boy Advance"               => { manufacturer: "Nintendo", logo_filename: "gba.png",      release_order: 11 },
  "Nintendo GameCube"              => { manufacturer: "Nintendo", logo_filename: "ngc.png",      release_order: 12 },
  "Xbox"                           => { manufacturer: "Microsoft",logo_filename: "xbox.png",     release_order: 13 },
  "Nintendo DS"                    => { manufacturer: "Nintendo", logo_filename: nil,            release_order: 14 },
  "PlayStation Portable"           => { manufacturer: "Sony",     logo_filename: "psp.png",      release_order: 15 },
  "Xbox 360"                       => { manufacturer: "Microsoft",logo_filename: "xbox360.png",  release_order: 16 },
  "PlayStation 3"                  => { manufacturer: "Sony",     logo_filename: "ps3.png",      release_order: 17 },
  "Wii"                            => { manufacturer: "Nintendo", logo_filename: "wii.png",      release_order: 18 },
  "PlayStation Vita"               => { manufacturer: "Sony",     logo_filename: "psvita.png",   release_order: 19 },
  "Nintendo 3DS"                   => { manufacturer: "Nintendo", logo_filename: "3ds.png",      release_order: 20 },
  "Xbox One"                       => { manufacturer: "Microsoft",logo_filename: "xboxone.png",  release_order: 21 },
  "PlayStation 4"                  => { manufacturer: "Sony",     logo_filename: "ps4.png",      release_order: 22 },
  "Wii U"                          => { manufacturer: "Nintendo", logo_filename: "wiiu.png",     release_order: 23 },
  "Nintendo Switch"                => { manufacturer: "Nintendo", logo_filename: "switch.png",   release_order: 24 },
  "Xbox Series X|S"                => { manufacturer: "Microsoft",logo_filename: "xboxseries.png",release_order: 25 },
  "PlayStation 5"                  => { manufacturer: "Sony",     logo_filename: "ps5.png",      release_order: 26 },
  "Nintendo Switch 2"              => { manufacturer: "Nintendo", logo_filename: "switch2.png",  release_order: 27 },
}.each do |name, attrs|
  Platform.find_by(name: name)&.update!(attrs)
  puts "#{name} mis à jour ✓"
end

puts "Done ! #{Platform.count} plateformes en base."
