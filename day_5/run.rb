def buttonify(str)
  case str
  when "bksp" then ->(mem) { mem.to_s[0..-2].to_i }
  when "oct" then ->(mem) { mem.to_s(8).to_i }
  when /\d->\d/ then ->(mem) { mem.to_s.gsub(*str.scan(/\d/)).to_i }
  when /\/\d/ then ->(mem) { mem / str[1].to_i }
  when /\*\d/ then ->(mem) { mem * str[1].to_i }
  when /\d/ then ->(mem) { debugger if $d; (mem.to_s + str).to_i }
  else raise
  end
end

def str_to_buttons(str) = str.scan(/\[(.*?)\]/).flatten.map { buttonify(it) }

def press_buttons(btns) = btns.inject(0) { |mem, b| b.call(mem) }

def part_1(buttons)
  (buttons + [nil])
    .repeated_permutation(3)
    .collect { press_buttons(it.compact) }
    .uniq
    .sum
end

buttons = str_to_buttons(File.readlines("input.txt").first)

puts part_1(buttons)

def press_button_w_safety(btn, start) = btn.call(start).then { it > 9999 ? start : it }

def collect_possible_outcomes(btns, starts)
  btns.flat_map { |btn| starts.map { |start| press_button_w_safety(btn, start) } }.to_set
end

def part_2(buttons)
  Set.new.tap do |outcomes|
    unhandled_outcomes = Set[0]

    until unhandled_outcomes.empty?
      new_outcomes = collect_possible_outcomes(buttons, unhandled_outcomes)
      unhandled_outcomes = new_outcomes - outcomes
      outcomes.merge(new_outcomes)
    end
  end
end

puts part_2(buttons).sum
