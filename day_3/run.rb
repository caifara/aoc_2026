map = File.readlines("input.txt").map(&:strip).map(&:chars)

heigth = map.length
width = map.first.length

counter = 0

map.each_with_index do |row, y|
  row.each_with_index do |top_left, x|
    next if top_left != "#"

    row[(x + 1)..-1].each_with_index do |top_right, l|
      next if top_right != "#"

      l += 1
      x2 = x + l

      next if map[y + l].nil?

      if (map[y + l][x] == "#" && map[y + l][x2] == "#")
        counter += 1
        # puts "#{x},#{y}  #{x2},#{y}  #{x},#{y + l}  #{x2},#{y + l}"
      end
    end
  end
end

# part 2

points = []
Point = Data.define(:x, :y)

map.each_with_index do |row, y|
  row.each_with_index do |char, x|
    next if char != "#"

    points << Point[x, y]
  end
end

sets = Set.new

while point = points.shift
  puts points.count
  points.each do |point2|
    dx = point2.x - point.x
    dy = point2.y - point.y

    point3 = Point[point.x - dy, point.y + dx]
    point4 = Point[point2.x - dy, point2.y + dx]

    next unless points.include?(point3)
    next unless points.include?(point4)

    sets << Set[point, point2, point3, point4]
  end
end

sets.each { puts it }
puts sets.length
