# frozen_string_literal: true

# Advent of Code 2026
#
# Robert Haines
#
# Public Domain

require 'rubygems'
require 'bundler/setup'

require_relative 'aoc2026/day'

module AOC2026
  INPUT_DIR = ::File.expand_path('../etc', __dir__)

  DAY_MAP = [
    'there_is_no_day_zero', # Day 0
    'dusty_shed',
    'fulminating_farmland',
    nil,
    'perilous_pier',
    'rhythmic_factory'      # Day 5
  ].freeze

  def self.class_from_day(day)
    class_name = day.split('_').map(&:capitalize).join
    class_path = "AOC2026::#{class_name}"
    class_path.split('::').reduce(Object) { |o, c| o.const_get c }
  end
end
