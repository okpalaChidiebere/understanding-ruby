require_relative "low_quality"
require_relative "high_quality"

class Song
  include Downloadable
end

song = Song.new
# ruby will realize that both files has the same module name declared, so it will automatically combine the two into one!
# in real-life, some code base might be so big this will be necessary for organizational pattern
puts song.download_low_quality
puts song.download_high_quality