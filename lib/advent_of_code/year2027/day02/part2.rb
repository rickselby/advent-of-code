# frozen_string_literal: true

module AdventOfCode
  module Year2027
    module Day02
      # https://adventofcode.com/2027/day/2
      class Part2 < Part1
        def result
          @char = "r"
          follow_instructions sort_chars
        end

        private

        def sort_chars
          chars.map { [it, PATTERN[1..].index(it)] }
               .sort { |a, b| b[1] <=> a[1] }
               .map { it[0] }
        end
      end
    end
  end
end
