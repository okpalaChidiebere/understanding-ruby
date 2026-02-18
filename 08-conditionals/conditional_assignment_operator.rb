# ||=
# The condition assign operation is used to assign value to a variable ONLY if the current value of that variable is nil

my_value = nil

p my_value

# since the value was initially nil, Ruby will set the value to 5
my_value ||= 5

p my_value


# this new assignment will not work because the value is no longer nil
my_value ||= 10

p my_value
