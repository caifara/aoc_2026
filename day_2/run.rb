require "debug"

program = File.readlines("input.txt").first.strip.split("").unshift("r")
# program = "roygbvroygbvroygbv".split("").unshift("r")

def calc_distance(program)
  wps = "roygbv"

  distance = 0
  program.each_cons(2) do |a, b|
    d = wps.index(b) - wps.index(a)
    d += 6 if d <= 0

    distance += d
  end

  distance
end

puts calc_distance(program)

def max_distance(program)
  order = "rvbgyo"
  calc_distance(program.sort { |a, b| order.index(a) <=> order.index(b) })
end

puts max_distance(program)
