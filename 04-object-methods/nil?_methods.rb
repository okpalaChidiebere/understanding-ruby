# the nil method exists for every type of object in Ruby but only returns true for the nil object
# We use to nil method to check if an object is of the type nil

puts 20.nil? # false
puts "".nil? # false

something = nil
puts something.nil? # true
