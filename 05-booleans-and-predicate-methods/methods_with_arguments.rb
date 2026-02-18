
# "B" is the argument passed to the  includes method. include expects one argument
puts "Bug Mac".include? "B" #prints true

# this is a better practice depending on who you talk to :) in Ruby. To wrap the arguments passed to a method in parenthesis
puts "Bug Mac".include?("B") #prints true


puts "Bug Mac".include?  # runtime ArgumentError r; we didn't pass any argument to the includes method. it expects at least one argument

puts "Bug Mac".include? "B", "A" # runtime ArgumentError; we try to pass two arguments to the includes method

puts("CHidi") # Still work!

puts("CHidi", "Ifeanyi") 

# method with multiple arguments
puts 10.between?(20, 30) #prints false
puts 10.between? 20, 30 #prints false