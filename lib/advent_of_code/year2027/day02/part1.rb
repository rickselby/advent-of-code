# frozen_string_literal: true

module AdventOfCode
  module Year2027
    module Day02
      # https://adventofcode.com/2027/day/2
      class Part1 < AdventOfCode::Part
        PATTERN = "roygbvroygbv"

        def result
          @char = "r"
          follow_instructions chars
        end

        private

        def move_to(char)
          start = PATTERN.index(@char)
          PATTERN[(start + 1)..].index(char) + 1
        end

        def follow_instructions(instructions)
          distance = 0
          instructions.each do |instruction|
            distance += move_to instruction
            @char = instruction
          end
          distance
        end
      end
    end
  end
end
