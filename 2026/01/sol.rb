#! /usr/bin/env ruby
# frozen_string_literal: true

def parse(fname)
  File.read(fname).lines.map(&:to_i)
end

def part1(fname)
  parse(fname).tally.sort_by(&:last).last(3).map(&:first).inject(:*)
end

def part2(fname)
  parse(fname).tally.sort_by(&:last).first(3).map(&:first).inject(:*)
end

if File.exist?('input')
  puts "Part 1: #{part1('input')}"
  puts "Part 2: #{part2('input')}"
end

require 'minitest/autorun'

class MyTest < Minitest::Test
  def test_part1
    assert_equal(186276, part1('sample'))
  end

  def test_part2
    assert_equal(193050, part2('sample'))
  end
end
