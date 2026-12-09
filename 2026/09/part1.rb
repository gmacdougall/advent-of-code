#! /usr/bin/env ruby
# frozen_string_literal: true

PRINT_TIME_PER_TYPE = {
  '|' => 2,
  '-' => 3,
  'F' => 5,
  '7' => 7,
  'L' => 11,
  'J' => 13,
}.freeze

class Node
  def initialize(x, y, type)
    @x = x
    @y = y
    @type = type
    @@all[[x, y]] = self
  end

  attr_reader :x, :y, :type

  def self.all = @@all
  def self.reset = @@all = {}
  def self.find(x, y) = @@all[[x, y]]

  def self.parse(fname)
    reset
    File.read(fname).lines.each_with_index do |row, y|
      row.strip.chars.each_with_index do |type, x|
        new(x, y, type)
      end
    end
  end

  def self.x_max = @@all.keys.map(&:first).max
  def self.y_max = @@all.keys.map(&:last).max
  def self.without_type = all.values.select { it.type == '.'}

  def self.deduce
    loop do
      before = without_type
      Node.all.values.each do |node|
        next unless node.type == '.'
        if deduced_type = node.deduce_type
          node.type = deduced_type
        end
      end
      after = without_type
      break if before == after
    end
  end

  def self.dump
    puts
    (0..y_max).each do |y|
      (0..x_max).each do |x|
        print find(x, y).type
      end
      puts
    end
    puts
  end

  def type=(t)
    @type = t
    @can_go = nil
  end

  def up = @@all[[x, y - 1]]
  def down = @@all[[x, y + 1]]
  def left = @@all[[x - 1, y]]
  def right = @@all[[x + 1, y]]

  def deduce_type
    d = dirs
    return '|' if d == [:up, :down] || (d.include?(:up) && up.connects?(:down) && d.include?(:down) && down.connects?(:up))
    return 'J' if d == [:up, :left] || (d.include?(:up) && up.connects?(:down) && d.include?(:left) && left.connects?(:right))
    return 'L' if d == [:up, :right] || (d.include?(:up) && up.connects?(:down) && d.include?(:right) && right.connects?(:left))
    return '7' if d == [:down, :left] || (d.include?(:down) && down.connects?(:up) && d.include?(:left) && left.connects?(:right))
    return 'F' if d == [:down, :right] || (d.include?(:down) && down.connects?(:up)  && d.include?(:right) && right.connects?(:left))
    return '-' if d == [:left, :right] || (d.include?(:left) && left.connects?(:right) && d.include?(:right) && right.connects?(:left))
  end

  def print_time
    (1 + y + x * 1000) * PRINT_TIME_PER_TYPE.fetch(type, 0)
  end

  def connects?(dir)
    can_go.size == 2 && can_go.include?(dir)
  end

  def can_go
    @can_go ||= case type
    when '#'
      []
    when '.'
      [:up, :down, :left, :right]
    when '|'
      [:up, :down]
    when '-'
      [:left, :right]
    when 'J'
      [:left, :up]
    when '7'
      [:left, :down]
    when 'F'
      [:right, :down]
    when 'L'
      [:right, :up]
    else
      raise type
    end
  end

  def dirs
    [
      can_go&.include?(:up) && up&.can_go&.include?(:down) && :up,
      can_go&.include?(:down) && down&.can_go&.include?(:up) && :down,
      can_go&.include?(:left) && left&.can_go&.include?(:right) && :left,
      can_go&.include?(:right) && right&.can_go&.include?(:left) && :right,
    ].select { it }
  end

  def adjacent
    dirs.map { public_send(it) }
  end
end

def part1(input)
  Node.parse(input)
  Node.deduce
  Node.all.values.sum(&:print_time)
end

def part2(input)
  input
end

if File.exist?('input')
  puts "Part 1: #{part1('input')}"
  puts "Part 2: #{part2('input')}"
end

require 'minitest/autorun'

class MyTest < Minitest::Test
  def test_part1
    assert_equal(290521, part1('sample'))
    assert_equal(1853455, part1('sample2'))
  end
end
