#! /usr/bin/env ruby
# frozen_string_literal: true

require 'pqueue'

def parse(fname)
  Node.reset
  input = File.read(fname).lines.map(&:strip)

  input.each do |line|
    left, right = line.split('-')

    from = Node.find(left.to_i)
    right.split(',').each do |r|
      to = Node.find(r.to_i)
      from.connect(to)
      to.connect(from)
    end
  end
end

class Node
  def initialize(n)
    @@all[n] = self
    @distance_to = {}
    @distance_to[n] = 0

    @n = n
    @connections = []

    @up = nil
    @down = nil
    @left = nil
    @right = nil
    @distance = Float::INFINITY

    @x = nil
    @y = nil
  end

  attr_reader :n, :connections, :distance_to
  attr_accessor :up, :down, :left, :right, :distance, :x, :y

  def self.all
    @@all ||= {}
  end

  def self.find(n)
    all[n] || new(n)
  end

  def self.reset = @@all = {}
  def self.reset_distance = all.each_value { it.distance = Float::INFINITY }

  def coords(x, y)
    @x = x
    @y = y
    self
  end

  def connect(to)
    @connections << to
  end

  def record_distance_to(dest)
    self.class.reset_distance
    @distance = 0

    queue = PQueue.new([self]) { |a, b| a.distance < b.distance }

    loop do
      node = queue.pop
      if node.n == dest
        @distance_to[dest] = node.distance
        return
      end

      node.connections.each do |conn|
        if node.distance + 1 < conn.distance
          conn.distance = node.distance + 1
          queue << conn
        end
      end
    end
  end

  def find_distance_to_all
    others = Node.all.keys.reject { it == n }
    others.each do |dest|
      record_distance_to(dest)
    end
    self
  end

  def inspect = "<Node n=#{n} @connections=#{@connections.map(&:n).join(',')}>"
end

def part1
  start = Node.all.values.sample.find_distance_to_all
  x1 = Node.find(start.distance_to.max_by(&:last).first).find_distance_to_all
  x2 = Node.find(x1.distance_to.max_by(&:last).first).find_distance_to_all

  possible_centers = x1.distance_to.map { |k, v| [k, x2.distance_to[k], v] }.select { _2 == _3 }.map(&:first)

  start = Node.find(possible_centers.sample).find_distance_to_all
  x3 = Node.find(start.distance_to.max_by(&:last).first).find_distance_to_all
  x4 = Node.find(x3.distance_to.max_by(&:last).first).find_distance_to_all

  x3.distance_to.map { |k, v| [k, x1.distance_to[k], x4.distance_to[k], v] }.select { _2 == _3 && _3 == _4 }.first.first
end

def part2
  corners = Node.all.values.select { it.connections.count == 2 }
  corners.each(&:find_distance_to_all)

  k1 = Node.find(1).coords(47, 30)
  k2 = Node.find(2).coords(29, 59)
  k3 = Node.find(3).coords(56, 35)

  top_left = corners.find { |c| c.distance_to[3] - c.distance_to[1] == (k3.y - k1.y) + (k3.x - k1.x) }
  top_right = corners.find { |c| c.distance_to[3] - c.distance_to[2] == (k3.y - k2.y) + (k2.x - k3.x) }
  bottom_left = corners.find { |c| c.distance_to[3] - c.distance_to[2] == (k2.y - k3.y) + (k3.x - k2.x) }

  width = top_left.distance_to[top_right.n]
  y_top = k1.y - (top_left.distance_to[1] + top_right.distance_to[1] - width) / 2

  height = top_left.distance_to[bottom_left.n]
  x_left = k1.x - (top_left.distance_to[1] + bottom_left.distance_to[1] - height) / 2

  known_nodes = [
    Node.find(1).coords(47, 30),
    Node.find(2).coords(29, 59),
    Node.find(3).coords(56, 35),
    top_left.coords(x_left, y_top)
  ]
  known_nodes.each(&:find_distance_to_all)

  target = Node.find(2026)
  target.find_distance_to_all

  poss = known_nodes.map do |node|
    dist = target.distance_to[node.n]
    (0..dist).flat_map do |dx|
      [
        [node.x + dx, node.y - (dist - dx)],
        [node.x + dx, node.y + (dist - dx)],
        [node.x - dx, node.y - (dist - dx)],
        [node.x - dx, node.y + (dist - dx)]
      ]
    end
  end
  matches = poss.inject(:&)
  raise if matches.size > 1

  matches.first.join(',')
end

if File.exist?('input')
  parse('input')
  puts "Part 1: #{part1}"
  puts "Part 2: #{part2}"
end
