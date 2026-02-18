names = ["bob", "chidi", "joe"]

names.each { |name| puts name.capitalize } # Bob, Chidi, Joe

[1, 2, 3, 4, 5].each do |num|
    calculation  = num * num
    puts "The square of #{num} is #{calculation}"
end


# example of a filtering operation
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

even_numbers = numbers.select { |num| num.even? }
puts even_numbers # [2, 4, 6, 8, 10]

odd_numbers = numbers.reject { |num| num.even? }
puts odd_numbers # [1, 3, 5, 7, 9]


# or long process
long_even_numbers = []
numbers.each { |num| long_even_numbers << num if num.even? }
puts long_even_numbers # [2, 4, 6, 8, 10]

# works for ranges as well
(1..10).each { |num| puts num if num.even? } # prints 2, 4, 6, 8, 10

# you can also use the `each_with_index` method to iterate over an array and get the index of each element as well. This is useful when you need to access the index of each element in the array while iterating over it.
names.each_with_index do |name, index|
  puts "The name at index #{index} is #{name.capitalize}"
end

def double_elements(array)
    final = []
  array.each { |element| final << element * 2 }
  final
end

def extract_long_words(array)
    final = []
    array.each { |word| final << word if word.length > 7 }
    final
end

def pastas_and_sauces (pastas, sauces)
    final = []
    pastas.each do |pasta|
        sauces.each do |sauce|
            final << "#{pasta.capitalize} with #{sauce.capitalize} sauce"
        end
    end
    final
end

def  product_of_number_and_index(array)
    final = 0
    array.each_with_index { |num, index| final += num * index }
    final
end

# you can also use the `map` method to iterate over an array and return a new array with the results of the block. The `map` method is a more concise way to achieve the same result as using `each` and pushing the results into a new array.
doubled_numbers = numbers.map { |num| num * 2 }
puts doubled_numbers # [2, 4, 6, 8, 10, 12, 14, 16, 18, 20]
puts doubled_numbers.length # 10 ; the map method returns a new array with the same number of elements as the original array, but with the results of the block applied to each element.

# you can also use the `map.with_index` method to iterate over an array and get the index of each element as well. This is useful when you need to access the index of each element in the array while iterating over it and returning a new array with the results of the block.
doubled_numbers_with_index = numbers.map.with_index { |num, index| num * index }
puts doubled_numbers_with_index # [0, 2, 6, 12, 20, 30, 42, 56, 72, 90] 

# you can also use collect instead of map. They are the same thing. The `collect` method is an alias for the `map` method, so they can be used interchangeably. The choice between them is mostly a matter of style and readability. Some developers prefer to use `map` because it is more concise, while others prefer to use `collect` because it is more descriptive of what the method does. Ultimately, it comes down to personal preference and the conventions of the codebase you are working in.
doubled_numbers_with_index = numbers.collect.with_index { |num, index| num * index }
puts doubled_numbers_with_index # [0, 2, 6, 12, 20, 30, 42, 56, 72, 90] 