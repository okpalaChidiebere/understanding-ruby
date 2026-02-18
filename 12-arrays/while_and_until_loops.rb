# you can use while loop to iterate over an array. The while loop will continue to execute the block of code as long as the condition is true. So we can use a while loop to iterate over an array until we reach the end of the array.

names = ["Ebube", "Chidiebere", "Ifeanyi", "Boniface", "Chukwuemeka"]

index = 0

while index < names.length
  puts "The name at index #{index} is #{names[index]}"
  index += 1
end

# you can also use the until loop to iterate over an array. The until loop will continue to execute the block of code as long as the condition is false. So we can use an until loop to iterate over an array until we reach the end of the array.

index = 0

until index >= names.length
  puts "The name at index #{index} is #{names[index]}"
  index += 1
end