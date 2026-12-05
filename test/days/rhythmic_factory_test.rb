# frozen_string_literal: true

# Advent of Code 2026
#
# Robert Haines
#
# Public Domain

require 'test_helper'
require 'aoc2026/days/rhythmic_factory'

class AOC2026::RhythmicFactoryTest < Minitest::Test
  BUTTONS = '[9] [*9] [/2] [1->9] [oct] [bksp]'
  PARSED_BUTTONS = [
    [:app, true, 9],
    [:mul, false, 9],
    [:div, false, 2],
    [:rep, false, 1, 9],
    [:oct, false],
    [:del, false]
  ].freeze

  def setup
    @rf = AOC2026::RhythmicFactory.new
  end

  def test_parse_button
    BUTTONS.split.each_with_index do |button, index|
      assert_equal(PARSED_BUTTONS[index], @rf.parse_button(button))
    end
  end

  def test_setup
    @rf.setup(BUTTONS)

    assert_equal(PARSED_BUTTONS, @rf.instance_variable_get(:@buttons))
  end

  def test_push_button # rubocop:disable Minitest/MultipleAssertions
    @rf.setup(BUTTONS)

    # Append.
    assert_equal(9, @rf.push_button(0, 0))
    assert_equal(99, @rf.push_button(9, 0))

    # Multiply.
    assert_equal(0, @rf.push_button(0, 1))
    assert_equal(18, @rf.push_button(2, 1))

    # Divide.
    assert_equal(0, @rf.push_button(0, 2))
    assert_equal(27, @rf.push_button(55, 2))
    assert_equal(13, @rf.push_button(27, 2))

    # Replace.
    assert_equal(9, @rf.push_button(1, 3))
    assert_equal(99, @rf.push_button(19, 3))
    assert_equal(32, @rf.push_button(32, 3))

    # Octal.
    assert_equal(0, @rf.push_button(0, 4))
    assert_equal(10, @rf.push_button(8, 4))
    assert_equal(173, @rf.push_button(123, 4))

    # Delete.
    assert_equal(0, @rf.push_button(0, 5))
    assert_equal(1, @rf.push_button(12, 5))
    assert_equal(12, @rf.push_button(123, 5))
  end

  def test_part1
    @rf.setup(BUTTONS)

    assert_equal(4268, @rf.part1)
  end

  def test_part2
    @rf.setup(BUTTONS)

    assert_equal(35_332_647, @rf.part2)
  end
end
