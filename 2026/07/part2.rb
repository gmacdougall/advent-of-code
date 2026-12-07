#! /usr/bin/env ruby
# frozen_string_literal: true

require 'z3'

def parse(fname)
  File.read(fname).lines.map(&:strip)
end

def solve(input, key)
  solver = Z3::Solver.new

  vars = {}

  input.join(' ').scan(/[A-Z]+/).each do |var|
    x = Z3.Real("#{var}_x")
    y = Z3.Real("#{var}_y")

    vars[var] ||= [x, y]
  end

  input.each do |line|
    case line
    when /(\w+) is at (\d+),(\d+)/
      foo = line.match /(\w+) is at (\d+),(\d+)/
      x, y = vars[foo[1]]
      solver.assert(x == foo[2].to_i)
      solver.assert(y == foo[3].to_i)
    when /(\w+) is ([+-]\d+),([+-]\d+) from (\w+)/
      foo = line.match /(\w+) is ([+-]\d+),([+-]\d+) from (\w+)/

      x1, y1 = vars[foo[1]]
      x2, y2 = vars[foo[4]]

      solver.assert(x1 == x2 + foo[2].to_i )
      solver.assert(y1 == y2 + foo[3].to_i )
    when /(\w+) is between (\w+) and (\w+)/
      foo = line.match /(\w+) is between (\w+) and (\w+)/

      x1, y1 = vars[foo[1]]
      x2, y2 = vars[foo[2]]
      x3, y3 = vars[foo[3]]

      solver.assert(x1 == (x2 + x3) / 2)
      solver.assert(y1 == (y2 + y3) / 2)
    else
      raise line
    end
  end

  raise unless solver.check == :sat

  hash = solver.model.to_h
  [
    hash[vars[key][0]].to_s,
    hash[vars[key][1]].to_s
  ].join(',')
end

puts solve(parse('input'), 'X')
