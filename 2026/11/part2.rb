#! /usr/bin/env ruby
# frozen_string_literal: true

def parse(fname)
  File.read(fname).lines.map { it.strip }
end

def build_procs(input)
  input.map do |inst|
    case inst
    when /acc = acc \+ (-?\d+) if acc (.) (-?\d+)$/
      m = inst.match(/acc = acc \+ (-?\d+) if acc (.) (-?\d+)$/)

      var = m[1].to_i
      cond = m[3].to_i

      if m[2] == '>'
        -> (acc) { acc > cond ? acc + var : acc}
      elsif m[2] == '<'
        -> (acc) { acc < cond ? acc + var : acc}
      end
    when /acc = (-?\d+) - acc if acc (.) (-?\d+)$/
      m = inst.match(/acc = (-?\d+) - acc if acc (.) (-?\d+)$/)

      var = m[1].to_i
      cond = m[3].to_i

      if m[2] == '>'
        -> (acc) { acc > cond ? var - acc : acc}
      elsif m[2] == '<'
        -> (acc) { acc < cond ? var - acc : acc}
      end
    when /acc = (-?\d+) - acc$/
      m = inst.match(/acc = (-?\d+) - acc/)

      var = m[1].to_i

      -> (acc) { var - acc }
    when /acc = acc \+ (-?\d+)$/
      m = inst.match(/acc = acc \+ (-?\d+)/)

      var = m[1].to_i

      -> (acc) { acc + var }
    else
      raise inst
    end
  end
end

def part1(procs, acc = 2026)
  procs.each do |proc|
    result = proc.call(acc)
    acc = result
  end
  acc
end

def part2(input)
  procs = build_procs(input)

  possibilities = Set.new([2026])
  input.reverse.each_with_index do |inst, idx|
    puts "Size: #{possibilities.size}, idx: #{idx + 1} of #{input.size}"
    case inst
    when /acc = acc \+ (-?\d+) if acc (.) (-?\d+)$/
      m = inst.match(/acc = acc \+ (-?\d+) if acc (.) (-?\d+)$/)
      new_possibilities = possibilities + possibilities.map do |poss|
        poss - m[1].to_i
      end
    when /acc = (-?\d+) - acc if acc (.) (-?\d+)$/
      m = inst.match(/acc = (-?\d+) - acc if acc (.) (-?\d+)$/)
      new_possibilities = possibilities + possibilities.map do |poss|
        poss * -1 + m[1].to_i
      end
    when /acc = (-?\d+) - acc$/
      m = inst.match(/acc = (-?\d+) - acc/)
      new_possibilities = possibilities.map do |poss|
        poss * -1 + m[1].to_i
      end
    when /acc = acc \+ (-?\d+)$/
      m = inst.match(/acc = acc \+ (-?\d+)/)
      new_possibilities = possibilities.map do |poss|
        poss - m[1].to_i
      end
    else
      raise inst
    end
    new_possibilities = new_possibilities.to_set
    new_possibilities.select! do |poss|
      possibilities.include?(procs[-(idx + 1)].call(poss))
    end
    possibilities = new_possibilities
  end
  possibilities.size
end

if File.exist?('input')
  #puts "Part 2: #{part2(parse('input'))}"
end

require 'minitest/autorun'

class MyTest < Minitest::Test
  def test_part2
    assert_equal(40, part2(parse('sample')))
  end
end
