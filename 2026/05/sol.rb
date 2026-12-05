#! /usr/bin/env ruby
# frozen_string_literal: true

def parse(fname)
  File.read(fname).lines.first.strip.split(' ')
end

class Microwave
  def initialize(value = 0)
    @value = value
  end

  attr_reader :value

  def call(inst)
    case inst
    when /\[\d\]/
      append inst[1].to_i
    when /\[\*\d\]/
      multiply inst[2].to_i
    when %r{\[/\d\]}
      divide inst[2].to_i
    when /\[\d->\d/
      replace inst[1], inst[4]
    when '[oct]'
      @value = @value.to_s(8).to_i
    when '[bksp]'
      @value /= 10
    else
      raise inst
    end
  end

  def append(num) = @value = @value == 0 ? num : @value * 10 + num
  def multiply(num) = @value *= num
  def divide(num) = @value /= num
  def replace(a, b) = @value = @value.to_s.gsub(a, b).to_i
end

def part1(input)
  found = (0..3).flat_map { input.repeated_permutation(it).to_a }.map do |buttons|
    m = Microwave.new
    buttons.each { m.call(it) }
    m.value
  end
  found.uniq.sum
end

def part2(input)
  found = Set.new
  to_test = [0]
  while to_test.any?
    test = to_test.pop
    next if found.include?(test)

    found << test

    input.each do |inst|
      m = Microwave.new(test)
      m.call(inst)

      next if found.include?(m.value)
      next if m.value > 9999

      to_test << m.value
    end
  end
  found.sum
end

if File.exist?('input')
  puts "Part 1: #{part1(parse('input'))}"
  puts "Part 2: #{part2(parse('input'))}"
end

require 'minitest/autorun'

class MyTest < Minitest::Test
  def test_part1
    assert_equal(4268, part1(parse('sample')))
  end

  def test_part2
    assert_equal(35_332_647, part2(parse('sample')))
  end
end
