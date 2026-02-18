# you can use the `begin` `end` keyword to make the area of code you suspect something might go wrong at the top level not just in functions

def sum(a, b)
  a + b
end

begin
  sum(3, "5")
rescue TypeError => e
  puts "One of the types is not valid"
rescue NoMethodError => e
  puts "Some method you're trying to invoke does not exist"
ensure
  puts "OK, wrapping things up. Have a nice day!"
end