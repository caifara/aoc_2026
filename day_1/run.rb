list = File.readlines("input.txt").map(&:to_i).tally.sort_by(&:last).map(&:first)
puts list.last(3).reduce(:*)
puts list.first(3).reduce(:*)
