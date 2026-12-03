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
  points = Set.new

  map.each_with_index do |row, y|
    row.each_with_index do |char, x|
      next if char != "#"

      points << Point[x, y]
    end
  end

  points
end

def part_1(points)
  points = points.dup
  solutions = []

  while point = points.shift
    points.select { |p| p.y == point.y }.each do |point2|
      dx = point2.x - point.x

      point3 = Point[point.x, point.y + dx]
      point4 = Point[point2.x, point2.y + dx]

      next unless points.include?(point3)
      next unless points.include?(point4)

      solutions << Set[point, point2, point3, point4]
    end
  end

  solutions
end

def part_2(points)
  points = points.dup
  solutions = []

  while point = points.shift
    points.each do |point2|
      dx = point2.x - point.x
      dy = point2.y - point.y

      point3 = Point[point.x - dy, point.y + dx]
      point4 = Point[point2.x - dy, point2.y + dx]

      next unless points.include?(point3)
      next unless points.include?(point4)

      solutions << Set[point, point2, point3, point4]
    end
  end

  solutions
end

points = points_from_map(map)

puts part_1(points).length
puts part_2(points).length
