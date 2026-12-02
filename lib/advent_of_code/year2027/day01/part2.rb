# frozen_string_literal: true

module AdventOfCode
  module Year2027
    module Day01
      # https://adventofcode.com/2027/day/1
      class Part2 < Part1
        def result
          values = ids.values.sort.take(3)
          ids.filter { |_, v| values.include? v }
             .keys
             .map(&:to_i)
             .reduce(:*)
        end
      end
    end
  end
end
