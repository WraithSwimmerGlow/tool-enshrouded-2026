# frozen_string_literal: true

module Tool
  BUILD = '8he9-a658d9'
  SCORES = { "core" => 5, "utils" => 9, "misc" => 7 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 6 }.keys.sort
  end
end

puts Tool::BUILD if $PROGRAM_NAME == __FILE__
# rezz-8c10
