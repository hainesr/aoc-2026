# frozen_string_literal: true

# Advent of Code 2026
#
# Robert Haines
#
# Public Domain

require_relative '../../aoc2026'

module AOC2026
  class RhythmicFactory < Day
    OPS = {
      app: ->(number, param) { (number * 10) + param },
      del: ->(number) { number / 10 },
      oct: ->(number) { number.to_s(8).to_i },
      mul: ->(number, param) { number * param },
      div: ->(number, param) { number / param },
      rep: ->(number, param1, param2) { number.to_s.gsub(param1.to_s, param2.to_s).to_i }
    }.freeze

    def setup(input = read_input_file.chomp)
      @buttons = input.split.map { |button| parse_button(button) }
    end

    def part1
      enumerate_button_sequences(3).map do |button_nums|
        button_nums.reduce(0) { |number, button_num| push_button(number, button_num) }
      end.uniq.sum
    end

    def part2
      nums_found = Array.new(10_000, false)
      button_nums = 0.upto(@buttons.length - 1).to_a
      search_queue = [0]

      until search_queue.empty?
        num = search_queue.shift
        next if nums_found[num]

        nums_found[num] = true
        button_nums.each do |button_num|
          new_num = push_button(num, button_num)
          search_queue << new_num if new_num <= 9999 && !nums_found[new_num]
        end
      end

      nums_found.map.with_index { |found, num| found ? num : 0 }.sum
    end

    def push_button(number, button_num)
      button = @buttons[button_num]
      OPS[button.first].call(number, *button[2..])
    end

    # Return an array of parsed buttons. The format is
    # `[operation, is_first_button, param1, param2]`, where `is_first_button`
    # is true if the button can be the first button in a sequence (i.e. it has
    # an effect when the current number is 0), and `param1` and `param2` are
    # optional parameters depending on the operation.
    def parse_button(button)
      case button
      when /\A\[(\d+)\]\z/
        [:app, true, Regexp.last_match(1).to_i]
      when /\A\[\*(\d+)\]\z/
        [:mul, false, Regexp.last_match(1).to_i]
      when %r{\A\[/(\d+)\]\z}
        [:div, false, Regexp.last_match(1).to_i]
      when /\A\[(\d+)->(\d+)\]\z/
        param = Regexp.last_match(1).to_i
        [:rep, param.zero?, param, Regexp.last_match(2).to_i]
      when '[oct]'
        [:oct, false]
      when '[bksp]'
        [:del, false]
      else
        raise "Unknown button: #{button}"
      end
    end

    # Enumerate all possible button sequences of the given length, returning an
    # array of arrays of button numbers. The first button in each sequence must
    # be one that has an effect when the current number is 0.
    def enumerate_button_sequences(length)
      button_nums = 0.upto(@buttons.length - 1).to_a

      length.downto(1).flat_map do |len|
        button_nums.repeated_permutation(len).select { |buttons| @buttons[buttons[0]][1] }
      end
    end
  end
end
