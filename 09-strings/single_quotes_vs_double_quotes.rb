
name = "Chidi"

# name is dynamically interpolated
puts "Hello #{name}, how are you"

# single quotes does not work for dynamically interpolated values. You you single quotes for literal strings
puts 'Hello #{name}, how are you'

# the `\n` character is interpolated
puts "Hello\nworld"

# the `\n` character is not interpolated
puts 'Hello\nworld' # prints `Hello\nworld`