# we use the `begin`` and `end`` keyword to mark the line(s) of code that we suspect something might go wrong

def sum(a, b)
  begin
    a + b
  rescue # this area is the section where we define logic of what to do when the error occur. This area will catch any type of error
    "Unknown"
  end
end

puts sum(3, 5)
puts sum(3, "5")
puts sum(nil, nil)

# also it is optional to use the begin keyword. so if you dont mark the start of the line of code, when the code fails, ruby will look for the rescure keyword and handle it there

def sum2(a, b)
    a + b
  rescue # this area is the section where we define logic of what to do when the error occur. This area will catch any type of error
    "Unknown2"
end

puts sum2(3, "5")