# A Range class is different from an Array class. A Range is a sequence of values with a start and end point, while an Array is a collection of values that can be accessed by their index positions. However, you can convert a Range to an Array using the `to_a` method. This will create an array containing all the values in the range. 

inclusive_nums = 1..5
exclusive_nums = 1...5

puts inclusive_nums.class # Range

puts inclusive_nums.to_a # [1, 2, 3, 4, 5]
puts exclusive_nums.to_a # [1, 2, 3, 4] 

puts inclusive_nums.to_a.class # Array
