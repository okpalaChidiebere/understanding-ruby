def sum(a, b)
  begin
    a + b
  rescue TypeError => e
    # convert the arguments passed in to integers
    a = a.to_i
    b = b.to_i
    retry # retry will go back to the begin section and try to run the code back again
  rescue NoMethodError => error
    # we can do whatever we want here
    a = 0
    b = 0
    retry
  end
end

puts sum(3, 5)
puts sum(3, "5")
puts sum("3", 5)
puts sum(nil, nil)
# be careful when using the retry keyword to avoid an infinite loop. Make sure to fix the root cause