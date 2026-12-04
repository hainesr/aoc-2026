# frozen_string_literal: true

# Advent of Code 2026
#
# Robert Haines
#
# Public Domain

require 'test_helper'
require 'aoc2026/days/dusty_shed'

class AOC2026::DustyShedTest < Minitest::Test
  IDS = <<~END_IDS
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
  END_IDS

  def setup
    @ds = AOC2026::DustyShed.new
  end

  def test_setup
    @ds.setup(IDS)

    assert_equal(
      [57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76],
      @ds.instance_variable_get(:@ids)
    )
  end

  def test_part1
    @ds.setup(IDS)

    assert_equal(186_276, @ds.part1)
  end

  def test_part2
    @ds.setup(IDS)

    assert_equal(193_050, @ds.part2)
  end
end
