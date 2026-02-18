# range is sequence of letters or numbers in order
# With Range you need a starting value and ending value
# We use ranges in Arrays Class, String Class and Random method as well as in other places in Ruby. So its important to understand how to use it and how it works.  



inclusive_nums = 1..5 # closed range (5 will be included). we are creating numbers from 1 to 5 inclusive of 5
exclusive_nums = 1...5 # open range (5 will be excluded). we are creating numbers from 1 to 5 exclusive of 5. So we get 1, 2, 3, 4 but not 5

puts inclusive_nums.class # Range

puts inclusive_nums.first # 1
puts exclusive_nums.first # 1
puts inclusive_nums.last # 5
puts exclusive_nums.last # 5. Although its there, Ruby excludes it

puts

# get the first three numbers
p inclusive_nums.first 3 # [1, 2, 3]
p exclusive_nums.first 3 # [1, 2, 3]
# get the lst three numbers
p inclusive_nums.last 3 # [3, 4, 5]
p exclusive_nums.last(3) # [2, 3, 4] # As you can see here Ruby excludes the 5
# last value
p inclusive_nums.last # [5]
p exclusive_nums.last # [4]
