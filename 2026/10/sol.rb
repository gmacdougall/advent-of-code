#! /usr/bin/env ruby
# frozen_string_literal: true

require 'pqueue'

class Node
  def initialize(x, y, type)
    @x = x
    @y = y
    @type = type
    @@all[[x, y]] = self
  end
  attr_reader :x, :y, :type
  attr_accessor :distance

  def self.all = @@all
  def self.reset = @@all = {}
  def self.find(x, y) = @@all[[x, y]]
  def self.reset_distance = all.values.each { it.distance = nil }

  def up = @@all[[x, y - 1]] || self
  def down = @@all[[x, y + 1]] || self
  def left = @@all[[x - 1, y]] || self
  def right = @@all[[x + 1, y]] || self
  def adjacent = [up, down, left, right].compact

  def distance_to(node) = (y - node.y).abs + (x - node.x).abs

  def possible_dirs
    %i[up down left right].reject { public_send(it) == self }
  end
end

def parse(fname)
  File.read(fname).split("\n\n").map { it.lines.map(&:strip).map(&:chars) }
end

def part1(input)
  input.map do |grid|
    Node.reset
    grid.each_with_index do |row, y|
      row.each_with_index do |char, x|
        next if char == '#'
        Node.new(x, y, char)
      end
    end

    robots = Node.all.values.select { it.type == '@' }

    robots.sum do |robot|
      Node.reset_distance
      robot.distance = 0
      queue = PQueue.new([robot]) { |a, b| a.distance < b.distance }

      node = nil
      loop do
        node = queue.pop
        break if node.type == 'S'

        node.adjacent.each do |adj|
          next if adj.distance

          adj.distance = node.distance + 1
          queue << adj
        end
      end
      node.distance
    end
  end.inject(:*)
end

DIRS = %i[up down left right]
def broadcast(grid)
  Node.reset
  grid.each_with_index do |row, y|
    row.each_with_index do |char, x|
      next if char == '#'
      Node.new(x, y, char)
    end
  end

  robots = Node.all.values.select { it.type == '@' }.sort_by(&:x)
  shelters = Node.all.values.select { it.type == 'S' }.sort_by(&:x)

  visited = Set.new
  queue = [
    [robots, 0]
  ]
  loop do
    robots, instructions = queue.shift
    key = robots.map(&:object_id).join('_')
    next if visited.include?(key)
    visited << key
    if robots.all? { it.type == 'S' }
      return instructions
    end

    DIRS.each do |dir|
      queue << [robots.map { it.public_send(dir) }, instructions + 1]
    end
  end
end

def part2(input)
  input.map { broadcast(it) }.inject(:*)
end

if File.exist?('input')
  puts "Part 1: #{part1(parse('input'))}"
  puts "Part 2: Too slow"
  # puts "Part 2: #{part2(parse('input'))}"
end

require 'minitest/autorun'

class MyTest < Minitest::Test
  def test_part1
    assert_equal(48384, part1(parse('sample')))
  end

  def test_broadcast
    assert_equal(21, broadcast(parse('sample')[0]))
    assert_equal(16, broadcast(parse('sample')[1]))
    assert_equal(34, broadcast(parse('sample')[2]))
  end
end
