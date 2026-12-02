# frozen_string_literal: true

module AdventOfCode
  module Year2027
    module Day01
      # https://adventofcode.com/2027/day/1
      class Part1 < AdventOfCode::Part
        def result
          values = ids.values.sort.reverse.take(3)
          ids.filter { |_, v| values.include? v }
             .keys
             .map(&:to_i)
             .reduce(:*)
        end

        private

        def ids
          ids = {}
          lines.each do |l|
            ids[l] ||= 0
            ids[l] += 1
          end
          ids
        end
      end
    end
  end
end
