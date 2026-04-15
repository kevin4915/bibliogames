class Game < ApplicationRecord
  belongs_to :platform, optional: true
  has_many :collected_games
end
