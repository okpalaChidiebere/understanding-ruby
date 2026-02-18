emptyArray = []
p emptyArray

digits = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
p digits # [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
puts digits # prints all the elements on a new line. So sometimes p method is useful to know when a variable is an array

# possible but not common :)
things = [1, 2, "hello"]

puts

# your array can be nested as well
spreadSheet = [
  ["Student", "Class", "Grade"],
  ["Sally", "Computer Science", 95],
  ["Ingrid", "Physics", 70]
]

# you can use parallel assignment to get the rows of the array. Its kinda of similar idea to destructing the array
first_row, second_row, third_row = spreadSheet
p first_row, second_row, third_row

puts

aName = "Ada"

#shorthand to create array of string
#instead of 
# names = ["john", "Chidi", "Ifeanyi"]
names = %w[John Chidi Ifeanyi] # the lowercase w does not allow string interpolation but the upper case W does. You can use [ ] or ( ) as well but best practice to represent array is []
p names

iNames = %W[John #{aName} Ifeanyi] # String Interpolated
p iNames # ["John", "Ada", "Ifeanyi"]
# learn more on Percent Strings https://docs.ruby-lang.org/en/3.0/syntax/literals_rdoc.html#label-Percent+Strings

puts

# length and size method are similar
puts iNames.size # 3
puts iNames.length # 3
# count method
puts iNames.count # 3
# count the number of times "Ada" is in the array. YOu can use this for strings, boolean, integer objects etc!
puts iNames.count("Ada") # 1
puts [1, 2, 3, 4, 2, 5].count 2 # 2 ; number 2 appears twice in the array

puts

puts names[0] # John
puts names[-3] # John ; same idea for strings :)

puts names[2] # Ifeanyi
puts names[-1] # Ifeanyi ; same idea for strings :)

names[4] = "Chiamaka" # add new element to the array
p names # ["John", "Chidi", "Ifeanyi", nil, "Chiamaka"]

names[3] = "Boniface" # replace the nil with boniface
p names # ["John", "Chidi", "Ifeanyi", "Boniface", "Chiamaka"]

# using the first method
p names.first # "John"
p names.first(3) # ["John", "Chidi", "Ifeanyi"] ; we go the first three elements of the array

# using the last method
p names.last # "Chiamaka"
p names.last(3) # ["Ifeanyi", "Boniface", "Chiamaka"] ; we go the first three elements of the array

#using the fetch method. 
puts names.fetch 2 # Ifeanyi
puts names.fetch(0) # John

# puts names.fetch(-10) # Throw an error exception. So your code will crash if you don't catch this error ot handle it gracefully
puts names.fetch(-10, "Ebube") # Ebube will be the default value returned by the fetch method, if the index does not exist! So no error will be thrown

# get multiple elements of an array. You can also use the range syntax to get multiple elements of an array.
p names[2,2] # ["Ifeanyi", "Boniface"]
p names.slice(2, 2) # ["Ifeanyi", "Boniface"]

puts

# you can also use the values_at method to access multiple parts of an array
p names # ["John", "Chidi", "Ifeanyi", "Boniface", "Chiamaka"]
p names.values_at(0, 3,4) # ["John", "Boniface", "Chiamaka"]
p names.values_at(0, -1) # ["John", "Chiamaka"]
p names.values_at(1, 1) # ["John", "Chiamaka"]


puts

#replace multiple array elements
names[2, 2] = ["Anthony", "Chika"] # replaces "Ifeanyi" and "Boniface" with "Anthony", "Chika". Note you can add more than two elements although you want to replace two elements after a certain index
p names # ["John", "Chidi", "Anthony", "Chika", "Chiamaka"]

puts

# append element to the end of an array
names.push("Nonye") # ["John", "Chidi", "Anthony", "Chika", "Chiamaka", "Nonye"]
# shovel works here as well. You can shovel more than one elements just like strings
names << "Ozoh" 
p names # ["John", "Chidi", "Anthony", "Chika", "Chiamaka", "Nonye", "Ozoh"]
# removes the last element 
p names.pop # "Ozoh"
p names # ["John", "Chidi", "Anthony", "Chika", "Chiamaka", "Nonye"]
p names.pop(2) # ["Chiamaka", "Nonye"]
# pop method removes and returns the removed element(s)
p names # ["John", "Chidi", "Anthony", "Chika"]


puts 

#Insert a new element(s) at a certain index and move the rest
names.insert(1, "Ezege") # ["John", "Ezege", "Chidi", "Anthony", "Chika", "Chiamaka", "Nonye", "Ozoh"]
names.insert(0, "Chima", "Nnaemeka") # ["Chima", "Nnaemeka", "John", "Ezege", "Chidi", "Anthony", "Chika", "Chiamaka", "Nonye", "Ozoh"]
p [1, 2].insert(4, 100) # [1, 2, nil, nil, 100]
p names

# shift and unshift method exists as well
puts 

puts [].empty? # true
puts [].length == 0 # true
puts [].nil? # false