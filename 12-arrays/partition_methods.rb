# partition methods are used to split an array into two or more arrays based on a condition. The partition method takes a block as an argument and returns an array of two arrays. The first array contains the elements that satisfy the condition in the block, while the second array contains the elements that do not satisfy the condition in the block.

numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

puts numbers.partition { |num| num.even? } # [[2, 4, 6, 8, 10], [1, 3, 5, 7, 9]]

# we use parallel assignment to assign the two arrays returned by the partition method to two separate variables. The first variable will contain the array of even numbers, while the second variable will contain the array of odd numbers.
even_numbers, odd_numbers = numbers.partition { |num| num.even? }

puts even_numbers # [2, 4, 6, 8, 10]
puts odd_numbers # [1, 3, 5, 7, 9]
