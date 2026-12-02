#! /usr/bin/env ruby
# frozen_string_literal: true

COLORS = 'roygbv'.chars

def parse(fname)
  File.read(fname).lines.first.strip
end

def part1(input)
  distance = 0
  current = COLORS.dup
  input.chars.each do |char|
    loop do
      distance += 1
      current.rotate!
      break if current.first == char
    end
  end
  distance
end

def part2(input)
  distance = 0
  current = COLORS.dup
  chars = input.chars
  while chars.any?
    distance += 1
    current.rotate!

    char = current.reverse.find { chars.include?(it) }
    idx = current.index(char)

    distance += idx
    current.rotate!(idx)
    chars.delete_at(chars.index(char))
  end
  distance
end

if File.exist?('input')
  puts "Part 1: #{part1(parse('input'))}"
  puts "Part 2: #{part2(parse('input'))}"
end

require 'minitest/autorun'

class MyTest < Minitest::Test
  def test_part1
    assert_equal(11, part1('roygbv'))
    assert_equal(30, part1('vbgyor'))
    assert_equal(35, part1('vvvvvv'))
  end

  def test_part2
    assert_equal(32, part2('rybryb'))
    assert_equal(33, part2('vrvbvg'))
    assert_equal(55, part2('groovyyoyo'))
    assert_equal(103, part2('roygbvroygbvroygbv'))
  end
end
