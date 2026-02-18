if 5 < 7
  puts "The math statement is true"
end

# the puts method will not invoked
if 5 < 3
  puts "Something totally different"
end

# this is using a predicate method in if statement
if 5.odd?
  puts "The number is indeed odd"
end

# one line syntax for if statement :)
puts "The number is indeed odd" if 5.odd? 

puts

color = "red"
#begin if and elseif
if color == "blue"
  puts "Color is Blue"
elsif color == "red"
   puts "Color is Blue"
end
#end if and elseif

puts

someNumber = 10
#begin if and elseif and else
if someNumber == 10
  puts "Number is 10"
elsif someNumber > 10
   puts "Number is greater than 10"
else
  puts "Number less than 10"
end
#end if and elseif and else

puts

if someNumber.even? && someNumber == 10
  puts "someNumber met both conditions"
end

# one line syntax for if statement. You can move the logic to the beginning of the if statement
puts "someNumber met both conditions" if someNumber.even? && someNumber == 10

if someNumber.even? || someNumber == 10
  puts "someNumber met one of the conditions"
end

# you can add parenthesis for better code readability or precedence
if (someNumber.even?) || someNumber == 10
  puts "someNumber met one of the conditions"
end

# NOTE: You can have nested ifs as well!