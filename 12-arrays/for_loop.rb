# for loop can be combined with arrays and ranges to iterate over a collection of items. We can use the for loop to iterate over an array or a range of numbers. 

# for loop with arrays
names = ["Ebube", "Chidiebere", "Ifeanyi", "Boniface", "Chukwuemeka"]

for name in names
  puts name
end

puts name # prints the last name in the array which is "Chukwuemeka". This is because the variable `name` is still accessible outside the for loop and it retains the value of the last iteration of the loop. So after the loop is done, `name` will have the value of the last element in the array which is "Chukwuemeka".

# for loop with ranges
for num in 1..5
  puts num
end

puts

# we can also use the for loop with the `each` method to iterate over an array. The `each` method is a more common way to iterate over an array in Ruby, but the for loop is still valid and can be used if you prefer it. 

names.each do |name|
  puts name
end