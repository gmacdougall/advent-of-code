def filter_range(range, op, comp, backwards = true)
  unless backwards
    if op == '<'
      op = '>'
      comp -= 1
    else
      op = '<'
      comp += 1
    end
  end

  a, b = range.minmax.map { |i| i.send(op, comp) }
  return range if a && b
  return nil if !a && !b
  a ? range.begin..(comp - 1) : (comp + 1)..range.end
end

def part2(input)
  ranges = [2026..2026]
  input.lines.reverse_each do |inst|
    inst = inst.split('= ').last
    inst, cond = inst.split ' if '

    if inst.start_with? 'acc +'
      i = inst.split(' ').last.to_i
      new_ranges = ranges.map { (it.min - i)..(it.max - i) }
    else
      i = inst.split(' ').first.to_i
      new_ranges = ranges.map { (i - it.max)..(i - it.min) }
    end

    if cond
      _, op, comp = cond.split(' ')
      comp = comp.to_i

      new_ranges.map! { |range| filter_range(range, op, comp) }
      ranges.map! { |range| filter_range(range, op, comp, false) }
      ranges += new_ranges
      ranges = ranges.compact
      ranges.sort_by!(&:min)

      loop do
        merge_idx = ranges.each_cons(2).find_index do |a, b|
          a.overlap?(b) || a.max + 1 == b.min
        end
        if merge_idx
          merge = ranges[merge_idx, 2]
          ranges[merge_idx, 2] = Range.new(*merge.flat_map(&:minmax).minmax)
        else
          break
        end
      end
    else
      ranges = new_ranges
    end
  end

  ranges.sum(&:size)
end

puts part2(File.read('input'))
