# frozen_string_literal: true

module Tool
  BUILD = '8he9-a658d9'
  SCORES = { "core" => 2, "utils" => 3, "misc" => 2 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 4 }.keys.sort
  end
end

puts Tool::BUILD if $PROGRAM_NAME == __FILE__
# ayzq-4c2e
