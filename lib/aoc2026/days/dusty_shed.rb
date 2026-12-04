# frozen_string_literal: true

# Advent of Code 2026
#
# Robert Haines
#
# Public Domain

require_relative '../../aoc2026'

module AOC2026
  class DustyShed < Day
    def setup(input = read_input_file.chomp)
      @ids = input.lines.map(&:to_i).tally.sort_by { |_, v| -v }
    end

    def part1
      @ids.first(3).map(&:first).reduce(:*)
    end

    def part2
      @ids.last(3).map(&:first).reduce(:*)
    end
  end
end
