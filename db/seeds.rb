service = IgdbService.new

# Nettoyage des plateformes supprimées
Platform.where(name: ["Neo Geo Pocket", "Hyper Neo Geo 64"]).destroy_all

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
  59,   # Atari 2600
  66,   # Atari 5200
  65,   # Atari 8-bit
  60,   # Atari 7800
  61,   # Atari Lynx
  63,   # Atari ST/STE
  62,   # Atari Jaguar
  410,  # Atari Jaguar CD
  79,   # Neo Geo MVS
  80,   # Neo Geo AES
  136,  # Neo Geo CD
  120,  # Neo Geo Pocket Color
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
  "Nintendo Entertainment System"       => { manufacturer: "Nintendo",  logo_filename: "nes.png",              release_order: 1,  logo_size: nil },
  "Game Boy"                            => { manufacturer: "Nintendo",  logo_filename: "gb.png",               release_order: 2,  logo_size: nil },
  "Atari 2600"                          => { manufacturer: "Atari",     logo_filename: "atari2600.png",        release_order: 3,  logo_size: nil },
  "Atari 8-bit"                         => { manufacturer: "Atari",     logo_filename: "atari8bit.png",        release_order: 4,  logo_size: nil },
  "Atari 5200"                          => { manufacturer: "Atari",     logo_filename: "atari5200.png",        release_order: 5,  logo_size: nil },
  "Atari 7800"                          => { manufacturer: "Atari",     logo_filename: "atari7800.png",        release_order: 6,  logo_size: nil },
  "Atari ST/STE"                        => { manufacturer: "Atari",     logo_filename: "atarist.png",          release_order: 7,  logo_size: nil },
  "Atari Lynx"                          => { manufacturer: "Atari",     logo_filename: "atarilynx.png",        release_order: 8,  logo_size: nil },
  "Neo Geo MVS"                         => { manufacturer: "SNK",       logo_filename: "neogeomvs.png",        release_order: 9,  logo_size: nil },
  "Neo Geo AES"                         => { manufacturer: "SNK",       logo_filename: "neogeoaes.png",        release_order: 10, logo_size: nil },
  "Sega Mega Drive/Genesis"             => { manufacturer: "Sega",      logo_filename: "genesis.png",          release_order: 11, logo_size: nil },
  "Super Nintendo Entertainment System" => { manufacturer: "Nintendo",  logo_filename: "snes.png",             release_order: 12, logo_size: nil },
  "Atari Jaguar"                        => { manufacturer: "Atari",     logo_filename: "atarijaguar.png",      release_order: 13, logo_size: nil },
  "Atari Jaguar CD"                     => { manufacturer: "Atari",     logo_filename: "atarijaguarcd.png",    release_order: 14, logo_size: nil },
  "Neo Geo CD"                          => { manufacturer: "SNK",       logo_filename: "neogeocd.png",         release_order: 15, logo_size: nil },
  "Sega Saturn"                         => { manufacturer: "Sega",      logo_filename: "saturn.png",           release_order: 16, logo_size: nil },
  "PlayStation"                         => { manufacturer: "Sony",      logo_filename: "ps1.png",              release_order: 17, logo_size: nil },
  "Nintendo 64"                         => { manufacturer: "Nintendo",  logo_filename: "n64.png",              release_order: 18, logo_size: 95  },
  "Game Boy Color"                      => { manufacturer: "Nintendo",  logo_filename: "gbc.png",              release_order: 19, logo_size: nil },
  "Neo Geo Pocket Color"                => { manufacturer: "SNK",       logo_filename: "neogeopocketcolor.png",release_order: 21, logo_size: nil },
  "Dreamcast"                           => { manufacturer: "Sega",      logo_filename: "dreamcast.png",        release_order: 23, logo_size: nil },
  "PlayStation 2"                       => { manufacturer: "Sony",      logo_filename: "ps2.png",              release_order: 24, logo_size: nil },
  "Game Boy Advance"                    => { manufacturer: "Nintendo",  logo_filename: "gba.png",              release_order: 25, logo_size: 95  },
  "Nintendo GameCube"                   => { manufacturer: "Nintendo",  logo_filename: "ngc.png",              release_order: 26, logo_size: 95  },
  "Xbox"                                => { manufacturer: "Microsoft", logo_filename: "xbox.png",             release_order: 27, logo_size: nil },
  "Nintendo DS"                         => { manufacturer: "Nintendo",  logo_filename: "ds.png",               release_order: 28, logo_size: nil },
  "PlayStation Portable"                => { manufacturer: "Sony",      logo_filename: "psp.png",              release_order: 29, logo_size: nil },
  "Xbox 360"                            => { manufacturer: "Microsoft", logo_filename: "xbox360.png",          release_order: 30, logo_size: nil },
  "PlayStation 3"                       => { manufacturer: "Sony",      logo_filename: "ps3.png",              release_order: 31, logo_size: nil },
  "Wii"                                 => { manufacturer: "Nintendo",  logo_filename: "wii.png",              release_order: 32, logo_size: nil },
  "PlayStation Vita"                    => { manufacturer: "Sony",      logo_filename: "psvita.png",           release_order: 33, logo_size: nil },
  "Nintendo 3DS"                        => { manufacturer: "Nintendo",  logo_filename: "3ds.png",              release_order: 34, logo_size: nil },
  "Xbox One"                            => { manufacturer: "Microsoft", logo_filename: "xboxone.png",          release_order: 35, logo_size: nil },
  "PlayStation 4"                       => { manufacturer: "Sony",      logo_filename: "ps4.png",              release_order: 36, logo_size: nil },
  "Wii U"                               => { manufacturer: "Nintendo",  logo_filename: "wiiu.png",             release_order: 37, logo_size: nil },
  "Nintendo Switch"                     => { manufacturer: "Nintendo",  logo_filename: "switch.png",           release_order: 38, logo_size: 95  },
  "Xbox Series X|S"                     => { manufacturer: "Microsoft", logo_filename: "xboxseries.png",       release_order: 39, logo_size: nil },
  "PlayStation 5"                       => { manufacturer: "Sony",      logo_filename: "ps5.png",              release_order: 40, logo_size: nil },
  "Nintendo Switch 2"                   => { manufacturer: "Nintendo",  logo_filename: "switch2.png",          release_order: 41, logo_size: 95  },
}.each do |name, attrs|
  Platform.find_by(name: name)&.update!(attrs)
  puts "#{name} mis à jour ✓"
end

puts "Done ! #{Platform.count} plateformes en base."
