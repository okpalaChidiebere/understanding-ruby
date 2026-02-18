# bang methods ends with a !
# bang methods performs mutation to the original reference of a variable
 

word = "spaghetti"

# word = word.capitalize
word.capitalize! # because of bang methods we don't need to do like line 7
puts word # => Spaghetti

word.upcase!
puts word # => SPAGHETTI

word.downcase!
puts word # => spaghetti

word.reverse!
puts word # => ittehgaps