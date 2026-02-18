puts 1 + 4 # 5
puts 1.+(4) #prints 3. This is the same as line 1. 1 is an Integer Object so we invoke the +() method ans pass argument to it. So the plus character is literally a method in the Integer class or Object. Remember that Ruby is an Object Oriented programming

puts

# the next 4 lines are all the same. It will result to 3
puts 10.div(3) # this will not return a Float. The div method returns an Integer but is does the division though :( You can confirm this using the class method like 10.div(3).class
puts 10./(3) # the / is like an alias for the div method. It opens up some creativity for your code in Ruby!
puts 10./ 3
puts 10 / 3
puts 10./ 3

puts

# for floats
puts 13.0.div(5.0)
puts 10./(3.0)
puts 10.0 / 3
puts 10.0./ 3