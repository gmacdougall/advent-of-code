#! /usr/bin/env ruby
# frozen_string_literal: true

def parse(fname)
  foo = File.read(fname).lines.map(&:strip).map { it.split(': ').last }
  [foo[0], foo[1].to_i, foo[2].to_i]
end

def part1(seed, start, length)
  password = seed
  (0..).each do |n|
    substr = password[n...(2*n + 1)]
    password = "#{password}#{substr.reverse}"

    break if password.length >= start + length
  end
  password[start-1...(start + length - 1)]
end

# Thanks to https://oeis.org/
def dest_start(n)
  k = (-1+Math.sqrt(1+8*n))/2
  k = k.floor
  k*(k+1)/2
end

def source(len, seed, idx)
  if idx < 0
    raise
  elsif idx < len
    return seed[idx]
  else
    step = (Math.sqrt(2 * (idx - len + 1)) + 0.5).floor
    source_start = step - 1
    source_end = source_start + step - 1

    ds = dest_start(idx - len)
    offset = idx - len - ds

    source(len, seed, source_end - offset)
  end
end

def part2(seed, start, length)
  seed_len = seed.size
  start += 100000000000000

  ((start - 1)...(start + length - 1)).map do |n|
    source(seed_len, seed, n)
  end.join
end

if File.exist?('input')
  puts "Part 1: #{part1(*parse('input'))}"
  puts "Part 2: #{part2(*parse('input'))}"
end

require 'minitest/autorun'

class MyTest < Minitest::Test
  def test_part1
    assert_equal('dceacbed', part1(*parse('sample')))
  end

  def test_part2
    assert_equal('edebcaac', part2(*parse('sample')))
  end
end
