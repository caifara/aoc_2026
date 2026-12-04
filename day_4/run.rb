barcodes = File.readlines("input.txt").map(&:strip)

def calc_pattern_length(bc)
  uniq_chars = bc.scan(/\w/).uniq
  bc_a = bc.chars

  case uniq_chars.length
  when 0, 1 then 1
  else
    uniq_chars.length.upto(bc.length) do |pattern_length|
      per_char_constraints = bc_a.each_slice(pattern_length).to_a.tap { it.last.fill("?", it.last.length...pattern_length) }.transpose.map { it.uniq.tap { it.delete("?") } }

      next if per_char_constraints.any? { it.length > 1 }

      return pattern_length
    end
  end
end

puts barcodes.sum { |bc| calc_pattern_length(bc) }

puts calc_pattern_length(barcodes.join(""))
