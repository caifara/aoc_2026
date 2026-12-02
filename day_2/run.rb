program = File.readlines("input.txt").first.strip.split("").unshift("r")
# program = "roygbvroygbvroygbv".split("").unshift("r")

def calc_distance(program)
  wps = "roygbv"

  program.each_cons(2).inject(0) do |distance, (a, b)|
    distance += (wps.index(b) - wps.index(a) - 1) % 6 + 1
  end
end

puts calc_distance(program)

def max_distance(program)
  order = "rvbgyo"
  calc_distance(program.sort { |a, b| order.index(a) <=> order.index(b) })
end

puts max_distance(program)
