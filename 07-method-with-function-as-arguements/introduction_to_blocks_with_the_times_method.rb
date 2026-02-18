
=begin
  In programming, we often have to write methods that take in function (known as blocks in ruby) as arguments. 
  When we do this, we can also pass in variables to those callbacks. These variables are called block variables, and they are defined within the block itself.
  So a block is a procedure or collection of code that helps a method do something
=end
5.times {puts "Ruby is awesome"} # `Ruby is awesome`  will be printed 5 times

# if you have more than one line of code for a procedure, then you use the do-end syntax
3.times do
  # some line of code
  # some line of code
  puts "Ruby is awesome"
  puts "I am having fun"
end

def increments_of_two
  10.times do |currentIndex|
    p currentIndex * 2
  end
end