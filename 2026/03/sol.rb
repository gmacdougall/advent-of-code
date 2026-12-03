#! /usr/bin/env ruby
# frozen_string_literal: true

def parse(fname)
  File.read(fname).lines.map { it.strip.chars }
end

def part1(input)
  squares = 0
  input.each_with_index do |row, y|
    row.each_with_index do |char, x|
      next unless char == '#'
      (1..).each do |n|
        break if input[y + n].nil?
        break if input[y + n][x + n].nil?
        points = [
          input[y][x + n],
          input[y + n][x],
          input[y + n][x + n],
        ]
        squares += 1 if points.all? { it == '#' }
      end
    end
  end
  squares
end

def part2(input)
  squares = 0
  input.each_with_index do |row, y|
    row.each_with_index do |char, x|
      next unless char == '#'
      (0..).each do |dy|
        break if input[y + dy].nil?
        (0..).each do |dx|
          break if dx == 0 && dy == 0
          break if input[y + dy][x + dx].nil?

          points = []

          py = y + dy
          px = x + dx
          next if py.negative? || px.negative?
          points << input[py]&.fetch(px)

          px -= dy
          py += dx
          next if py.negative? || px.negative?
          points << input[py]&.fetch(px)

          px -= dx
          py -= dy
          next if py.negative? || px.negative?
          points << input[py]&.fetch(px)

          squares += 1 if points.all? { it == '#' }
        end
      end
    end
  end
  squares
end

if File.exist?('input')
  puts "Part 1: #{part1(parse('input'))}"
  puts "Part 2: #{part2(parse('input'))}"
end

require 'minitest/autorun'

class MyTest < Minitest::Test
  def test_part2
    assert_equal(1, part2(parse('rotate1')))
    assert_equal(1, part2(parse('rotate2')))
    assert_equal(1, part2(parse('rotate3')))
    assert_equal(1, part2(parse('rotate4')))
  end
end
