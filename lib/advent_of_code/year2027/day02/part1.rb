# frozen_string_literal: true

module AdventOfCode
  module Year2027
    module Day02
      # https://adventofcode.com/2027/day/2
      class Part1 < AdventOfCode::Part
        PATTERN = "roygbvroygbv".freeze

        def result
          @char = "r"
          distance = 0
          chars.each do |instruction|
            distance += move_to instruction
            @char = instruction
          end
          distance
        end

        private

        def move_to(char)
          start = PATTERN.index(@char)
          PATTERN[(start + 1)..].index(char) + 1
        end
      end
    end
  end
end
