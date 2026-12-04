# frozen_string_literal: true

# Advent of Code 2026
#
# Robert Haines
#
# Public Domain

require_relative '../../aoc2026'

module AOC2026
  class FulminatingFarmland < Day
    WAYPOINTS = 'roygbv'.chars.map.with_index { |c, i| [c.to_sym, i] }.to_h.freeze
    WAYPOINTS_REV = 'vbgyo'.chars.map(&:to_sym).freeze

    def setup(input = read_input_file.chomp)
      @program = input.chars.map(&:to_sym)
    end

    def part1(current = :r)
      @program.reduce(0) do |sum, to|
        dist = (WAYPOINTS[to] - WAYPOINTS[current])
        current = to
        sum + (dist.positive? ? dist : dist + WAYPOINTS.size)
      end
    end

    def part2(current = :r)
      groups = @program.tally
      groups[current] += 1

      groups.reduce(0) { |sum, (_, v)| sum + ((v - 1) * 6) } + WAYPOINTS_REV.reduce(0) do |sum, to|
        next sum if groups[to].nil?

        dist = (WAYPOINTS[to] - WAYPOINTS[current])
        current = to
        sum + (dist.positive? ? dist : dist + WAYPOINTS.size)
      end
    end
  end
end
