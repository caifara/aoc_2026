barcodes = File.readlines("input.txt").map(&:strip)

def calc_pattern_length(bc)
  uniq_chars = bc.scan(/\w/).uniq

  return 1 if uniq_chars.length <= 1

  uniq_chars.length.upto(bc.length) do |pattern_length|
    per_char_constraints = bc.chars.each_slice(pattern_length).to_a.tap { it.last.fill("?", it.last.length...pattern_length) }.transpose.map { it.uniq.tap { it.delete("?") } }

    return pattern_length if per_char_constraints.none? { it.length > 1 }
  end
end

puts barcodes.sum { calc_pattern_length(it) }
puts calc_pattern_length(barcodes.join(""))
