def sum(a, b)
  begin
    a + b
  rescue TypeError => e
    a = a.to_i
    b = b.to_i
    retry
  rescue NoMethodError => error
    puts "Can't solve this, sorry"
  ensure # ensure block is similar to finally in js. Where we want to run a piece of code no matter what; whether on success or on failure
    puts "I'm always going to run"
  end
end

puts sum(3, 5)
puts sum(3, "5")
puts sum("3", 5)
puts sum(nil, nil)