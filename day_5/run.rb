require "../helpers"

buttons_str = File.readlines("input.txt").first
# buttons_str = "[9] [*9] [/2] [1->9] [oct] [bksp]"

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

def press_button_w_safety(btn, start)
  r = btn.call(start)

  r > 9999 ? start : r
end

def collect_possible_outcomes(btns, starts)
  btns.flat_map { |btn| starts.map { |start| press_button_w_safety(btn, start) } }.to_set
end

puts (str_to_buttons(buttons_str) + [nil]).repeated_permutation(3).collect { press_buttons(it.compact) }.uniq.sum

outcomes = Set[0]
unhandled_outcomes = Set[0]
btns = str_to_buttons(buttons_str)

loop do
  new_outcomes = collect_possible_outcomes(btns, unhandled_outcomes)
  unhandled_outcomes = new_outcomes - outcomes
  outcomes.merge(new_outcomes)
  break if unhandled_outcomes.empty?
end

puts outcomes.sum
