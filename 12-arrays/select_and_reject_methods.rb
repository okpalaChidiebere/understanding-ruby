# select - returns a new array containing all elements of the original array for which the given block returns a truthy value. In other words, it selects the elements that satisfy the condition specified in the block.

# reject - returns a new array containing all elements of the original array for which the given block returns a falsy value. In other words, it rejects the elements that satisfy the condition specified in the block and returns the remaining elements.

# so select and reject are use for filtering an array based on a condition specified in the block. The select method returns the elements that satisfy the condition, while the reject method returns the elements that do not satisfy the condition.

numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

even_numbers = numbers.select { |num| num.even? }
puts even_numbers # [2, 4, 6, 8, 10]

odd_numbers = numbers.reject { |num| num.even? }
puts odd_numbers # [1, 3, 5, 7, 9]  


# palindrome example. 
# A palindrome is a word, phrase, number, or other sequence of characters that reads the same forward and backward (ignoring spaces, punctuation, and capitalization). For example, "level", "deed", and "noon" are palindromes because they read the same backward as forward. On the other hand, "ruby" and "python" are not palindromes because they do not read the same backward as forward.
words = ["level", "deed", "noon", "ruby", "python"]
palindromes = words.select { |word| word == word.reverse }
puts palindromes # ["level", "deed", "noon"]



# Bonus Info

# There is also the find/detect method which returns the first element that satisfies the condition specified in the block. If no element satisfies the condition, it returns nil.
first_even_number = numbers.find { |num| num.even? }
puts first_even_number # 2

first_odd_number = numbers.detect { |num| num.odd? }
puts first_odd_number # 1


# there is also the any? and all? methods which are used to check if any or all elements in an array satisfy a condition specified in the block.
has_even_number = numbers.any? { |num| num.even? }
puts has_even_number # true

all_even_numbers = numbers.all? { |num| num.even? }
puts all_even_numbers # false   