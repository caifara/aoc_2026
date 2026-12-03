require "debug"
map = File.readlines("input.txt").map(&:strip).map(&:chars)

Point = Data.define(:x, :y)

class Set
  def shift
    el = first
    delete(el)
    el
  end
end

def points_from_map(map)
  map.each_with_index.with_object(Set.new) do |(row, y), points|
    row.each_with_index do |char, x|
      next if char != "#"

      points << Point[x, y]
    end
  end
end

def test_points(points)
  points = points.dup
  solutions = 0

  try_solution = ->(p1, p2) { solutions += 1 if points.include?(p1) && points.include?(p2) }

  while point = points.shift
    yield try_solution, point, points
  end

  solutions
end

def part_1(points)
  test_points(points) do |try_solution, point, points|
    points.select { |p| p.y == point.y }.each do |point2|
      dx = point2.x - point.x

      try_solution.call(Point[point.x, point.y + dx], Point[point2.x, point2.y + dx])
    end
  end
end

def part_2(points)
  test_points(points) do |try_solution, point, points|
    points.each do |point2|
      dx = point2.x - point.x
      dy = point2.y - point.y

      try_solution.call(Point[point.x - dy, point.y + dx], Point[point2.x - dy, point2.y + dx])
    end
  end
end

points = points_from_map(map)

puts part_1(points)
puts part_2(points)
