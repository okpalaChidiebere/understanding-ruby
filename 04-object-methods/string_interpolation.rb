name = "Chidi"

# name is dynamically interpolated
puts "Hello #{name}, how are you"

# interpolation is useful for dynamically injecting integers into string

age = 30
puts "I am #{age} years old" # "I am " + age + "years old" will not work

x = 3
y = 30
puts "The sum of #{x} + #{y} is #{x + y}"

# single quotes does not work for dynamically interpolated values. You you single quotes for literal strings
puts 'The sum of #{x} + #{y} is #{x + y}'

# the `\n` character is interpolated
puts "Hello\nworld"

# the `\n` character is not interpolated
puts 'Hello\nworld'