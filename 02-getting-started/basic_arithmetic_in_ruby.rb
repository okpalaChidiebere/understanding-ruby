puts 1 + 4
puts -6+13  # this will work in ruby but for good practice and code readability, its better to write `puts -6 + 13`
puts 10 - 6
puts 3 * 8 # multiplication


puts 10 / 5 # prints 2

puts 12 / 5 # prints 2. The rest of the number after decimals will be thrown away. Whole numbers gives you whole results

puts 12.0 / 5 #prints 2.4. If you want to see the remainder, one of the numbers has to be a float. C++ language follows this same syntax
puts 12 / 5.0 #prints 2.4
puts 12.0 / 5.0 #prints 2.4


puts 0.5 / 2 # prints 0.25. FYI you cannot do .5 / 2 For numbers less than 0, you must prefix them with 0. Javascript will not care but Ruby does

puts 5 % 2 #prints 1. Modulo gives you the remainder