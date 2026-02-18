alphabet = "a".."z" # include the z
puts alphabet.class # Range
puts alphabet.first # a
p alphabet.first(3) # ["a", "b", "c"]

alphabet = "A".."z" # It will be A-Z, a-z. Upper case letters first, the lowercase lasters after

puts alphabet.include? "j" # true
puts alphabet.include?("z") # true

# member function works thesame as include
puts alphabet.member? "k" # true

# === symbol works thesame way as includes for ranges
puts alphabet === "J" #true