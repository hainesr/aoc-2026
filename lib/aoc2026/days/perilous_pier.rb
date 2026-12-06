# frozen_string_literal: true

# Advent of Code 2026
#
# Robert Haines
#
# Public Domain

require_relative '../../aoc2026'

module AOC2026
  class PerilousPier < Day
    def setup(input = read_input_file.chomp)
      @barcodes = input.lines(chomp: true).map(&:chars)
    end

    def part1
      @barcodes.sum { |barcode| minimum_pattern_length(barcode) }
    end

    def part2
      minimum_pattern_length(@barcodes.flatten)
    end

    def minimum_pattern_length(barcode)
      1.upto(barcode.length).find { |length| pattern_length?(barcode, length) }
    end

    def pattern_length?(barcode, length)
      0.upto(length).all? do |i|
        target_colour = '?'

        (i...barcode.length).step(length).all? do |j|
          colour = barcode[j]
          match = colour == target_colour || colour == '?' || target_colour == '?'
          target_colour = colour if colour != '?'

          match
        end
      end
    end
  end
end
