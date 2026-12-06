# frozen_string_literal: true

# Advent of Code 2026
#
# Robert Haines
#
# Public Domain

require 'test_helper'
require 'aoc2026/days/perilous_pier'

class AOC2026::PerilousPierTest < Minitest::Test
  INPUT = <<~END_INPUT
    rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???
  END_INPUT

  INPUT2 = <<~END_INPUT2
    rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r
  END_INPUT2

  def setup
    @pp = AOC2026::PerilousPier.new
  end

  def test_setup
    @pp.setup(INPUT)

    assert_equal(
      [
        %w[r g b r g b r g b r],
        %w[? r v],
        %w[o ? ? v ? ? ? y],
        %w[? ? b g ? v ? ?],
        %w[? ? b ? ? ? ? ?],
        %w[? ? ?]
      ],
      @pp.instance_variable_get(:@barcodes)
    )
  end

  def test_pattern_length
    barcodes = @pp.setup(INPUT)

    assert(@pp.pattern_length?(barcodes[0], 3))
    refute(@pp.pattern_length?(barcodes[0], 4))

    assert(@pp.pattern_length?(barcodes[1], 2))
    assert(@pp.pattern_length?(barcodes[1], 3)) # This can be 3, but 2 is the minimum.

    assert(@pp.pattern_length?(barcodes[2], 5))
    refute(@pp.pattern_length?(barcodes[2], 4))

    assert(@pp.pattern_length?(barcodes[3], 4))
    refute(@pp.pattern_length?(barcodes[3], 3))

    assert(@pp.pattern_length?(barcodes[4], 1))

    assert(@pp.pattern_length?(barcodes[5], 1))
  end

  def test_minimum_pattern_length
    barcodes = @pp.setup(INPUT)

    assert_equal(3, @pp.minimum_pattern_length(barcodes[0]))
    assert_equal(2, @pp.minimum_pattern_length(barcodes[1]))
    assert_equal(5, @pp.minimum_pattern_length(barcodes[2]))
    assert_equal(4, @pp.minimum_pattern_length(barcodes[3]))
    assert_equal(1, @pp.minimum_pattern_length(barcodes[4]))
    assert_equal(1, @pp.minimum_pattern_length(barcodes[5]))
  end

  def test_part1
    @pp.setup(INPUT)

    assert_equal(16, @pp.part1)
  end

  def test_part2
    @pp.setup(INPUT2)

    assert_equal(16, @pp.part2)
  end
end
