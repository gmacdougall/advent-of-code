#! /usr/bin/env ruby
# frozen_string_literal: true

def parse(fname)
  File.read(fname).lines.map(&:strip)
end

def solve(input, key)
  vars = {}
  input.each do |line|
    case line
    when /(\w+) is at (\d+),(\d+)/
      foo = line.match(/(\w+) is at (\d+),(\d+)/)
      vars[foo[1]] = -> { [foo[2].to_i, foo[3].to_i] }
    when /(\w+) is ([+-]\d+),([+-]\d+) from (\w+)/
      foo = line.match(/(\w+) is ([+-]\d+),([+-]\d+) from (\w+)/)
      vars[foo[1]] = lambda {
        x, y = vars[foo[4]].call
        [x + foo[2].to_i, y + foo[3].to_i]
      }
    when /(\w+) is between (\w+) and (\w+)/
      foo = line.match(/(\w+) is between (\w+) and (\w+)/)
      vars[foo[1]] = lambda {
        x1, y1 = vars[foo[2]].call
        x2, y2 = vars[foo[3]].call
        [(x1 + x2) / 2, (y1 + y2) / 2]
      }
    else
      raise line
    end
  end
  vars[key].call.join(',')
end

def part1(input) = solve(input, 'SHOVEL')

if File.exist?('input')
  puts "Part 1: #{part1(parse('input'))}"
end

require 'minitest/autorun'

class MyTest < Minitest::Test
  def test_part1
    assert_equal('10185,13797', part1(parse('sample')))
  end
end
