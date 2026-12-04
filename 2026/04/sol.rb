#! /usr/bin/env ruby
# frozen_string_literal: true

def parse(fname)
  File.read(fname).lines.map(&:strip)
end

def shortest(input)
  (1..).each do |size|
    poss = []
    input.chars.each_with_index do |c, idx|
      pidx = idx % size
      poss[pidx] ||= Set.new
      poss[pidx] << c unless c == '?'
    end
    return size if poss.all? { it.size < 2 }
  end
end

def part1(input)
  input.sum { shortest it }
end

def part2(input)
  shortest input.join
end

if File.exist?('input')
  puts "Part 1: #{part1(parse('input'))}"
  puts "Part 2: #{part2(parse('input'))}"
end

require 'minitest/autorun'

class MyTest < Minitest::Test
  def test_part1
    assert_equal(16, part1(parse('sample')))
  end

  def test_part2
    assert_equal(16, part2(parse('sample2')))
  end
end
