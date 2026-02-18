# Predicate methods are methods that returns a boolean value. They are used to ask questions about an object.
# In Ruby, It is a good practice to follow this convention when naming your predicate methods that they end with a question mark. This is not a requirement but it is a good practice to follow eg Object.method? 


# the question mark at the end, communicates to a reader of your code that the method returns a boolean.
puts 10.odd? # the odd method returns a boolean

puts 8.negative? #prints false

puts "Big Mac".include?("a") # true
puts "Big Mac".include? "A" # false