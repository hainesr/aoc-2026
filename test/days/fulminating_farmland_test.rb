# frozen_string_literal: true

# Advent of Code 2026
#
# Robert Haines
#
# Public Domain

require 'test_helper'
require 'aoc2026/days/fulminating_farmland'

class AOC2026::FulminatingFarmlandTest < Minitest::Test
  PROGRAMS = [
    ['obbvb', 16],
    ['roygbv', 11],
    ['vbgyor', 30],
    ['vvvvvv', 35]
  ].freeze

  def setup
    @ff = AOC2026::FulminatingFarmland.new
  end

  def test_setup
    PROGRAMS.each do |(program, _)|
      @ff.setup(program)

      assert_equal(program.chars.map(&:to_sym), @ff.instance_variable_get(:@program))
    end
  end

  def test_part1
    PROGRAMS.each do |(program, expected)|
      @ff.setup(program)

      assert_equal(expected, @ff.part1)
    end
  end
end
