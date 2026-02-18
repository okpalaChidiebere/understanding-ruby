# symbols are lightweight strings.

# symbol are like strings but they are immutable. They are used as identifiers for things like method names, variable names, etc. They are also used as keys in hashes. They are more memory efficient than strings because they are immutable and they are only stored once in memory. So if you have multiple instances of the same symbol, they will all point to the same object in memory. This is why symbols are often used as keys in hashes, because they are more memory efficient than strings.

# you can create a symbol using the colon syntax. The name of the symbol can be any valid Ruby identifier, but it cannot start with a number or contain spaces. If you want to create a symbol with spaces or special characters, you can use the string syntax and then convert it to a symbol using the `to_sym` method.
symbol1 = :my_symbol
puts symbol1 # :my_symbol
puts symbol1.class # Symbol
symbol2 = :my_symbol
puts symbol1.object_id # 70164494244160
puts symbol2.object_id # 70164494244160. This shows that symbol1 and symbol2 are referencing the same object in memory because they have the same object id. This is because symbols are immutable and they are only stored once in memory, so when we create a symbol with the

puts

symbol2 = "my symbol".to_sym
puts symbol2 # :my symbol
puts symbol2.class # Symbol

puts

# symbols are immutable, so you cannot modify them after they have been created. If you try to modify a symbol, you will get a runtime error.
symbol3 = :immutable_symbol
puts symbol3 # :immutable_symbol
symbol3 << " modified" # this will throw a runtime error because we are trying to modify an immutable symbol object


# You can use symbols as keys in hashes. This is a common use case for symbols because they are more memory efficient than strings. When you use a symbol as a key in a hash, it is stored as a single object in memory, so if you have multiple instances of the same symbol as keys in the hash, they will all point to the same object in memory.
my_hash = {
  :name => "Ebube",
  :age => 30,
  :city => "Lagos"
}
puts my_hash # {:name=>"Ebube", :age=>30, :city=>"Lagos"}
puts my_hash[:name] # Ebube
puts my_hash[:age] # 30
puts my_hash[:city] # Lagos

# a shorthand syntax for using symbols as keys in hashes is to use the symbol name followed by a colon instead of the hash rocket syntax. This is called the JSON style syntax for hashes. This syntax is only valid when the keys are symbols and they are valid Ruby identifiers (they cannot start with a number or contain spaces).
my_hash2 = {
  name: "Ebube",
  age: 30,
  city: "Lagos"
}
puts my_hash2 # {:name=>"Ebube", :age=>30, :city=>"Lagos"}
puts my_hash2[:name] # Ebube

# adding new key-value pair to a hash with symbol keys using the shorthand syntax 
my_hash2[:email] = "ebube@example.com"
puts my_hash2 # {:name=>"Ebube", :age=>30, :city=>"Lagos", :email=>"ebube@example.com"}

# anther way is to call the store method on the hash and pass in the key and value as arguments to the store method. This will add a new key-value pair to the hash.
my_hash2.store(:phone, "123-456-7890")
puts my_hash2 # {:name=>"Ebube", :age=>30, :city=>"Lagos", :email=>"ebube@example.com", :phone=>"123-456-7890"}

# to modify the value of an existing key in the hash, you can simply assign a new value to the key using the assignment operator. This will update the value associated with that key in the hash.
my_hash2[:age] = 31
puts my_hash2 # {:name=>"Ebube", :age=>31, :city=>"Lagos", :email=>"ebube@example.com", :phone=>"123-456-7890"}

red = 200
green = 100
blue = 50
color = {
  red: red,
  green: green,
  blue: blue
}
#shorthand syntax
color2 = {
  red:,
  green:,
  blue:
}
puts color # {:red=>200, :green=>100, :blue=>50}
puts color2 # {:red=>200, :green=>100, :blue=>50}



# check for has include? method for hashes. This method checks if a key is present in the hash and returns true or false.
puts color.include?(:red) # true
puts color.include?(:yellow) # false
puts color.include("red") # false because "red" is a string and not a symbol, so it is not a key in the hash. The keys in the hash are symbols, so we need to use the symbol :red to check for its presence in the hash. If we use the string "red", it will not match any of the keys in the hash and it will return false.
puts color.key?(:red) # true. This is another method that checks if a key is present in the hash and returns true or false. This method is an alias for the include? method, so it does the same thing as the include? method.
puts color.has_key?(:red) # true. This is another method that checks if a key is present in the hash and returns true or false. This method is also an alias for the include? method, so it does the same thing as the include? method. So you can use any of these three methods to check for the presence of a key in a hash, but the include? method is more commonly used and more concise, so its better to use the include? method for readability and consistency with the rest of the code.
puts color.has_value?(200) # true. This method checks if a value is present in the hash and returns true or false. So this checks if the value 200 is present in the hash, which it is because it is the value associated with the key :red in the hash.

#deleting a key-value pair from a hash using the delete method. This method takes a key as an argument and removes the key-value pair associated with that key from the hash. It returns the value associated with the deleted key, or nil if the key was not found in the hash.
deleted_value = color.delete(:red)
puts deleted_value # 200. This is the value associated with the deleted key :red in the hash.
puts color # {:green=>100, :blue=>50}. This is the hash after the key-value pair with the key :red has been deleted from the hash.



#nerging hashes using the merge method. This method takes another hash as an argument and returns a new hash that contains all the key-value pairs from both hashes. If there are duplicate keys in the two hashes, the values from the second hash will overwrite the values from the first hash in the resulting merged hash.
hash1 = {
  name: "Ebube",
  age: 30,
  city: "Lagos"
}

hash2 = {
  name: "Chiamaka",
  email: "chiamaka@example.com",
  phone: "123-456-7890"
}
merged_hash = hash1.merge(hash2)
puts merged_hash # {:name=>"Chiamaka", :age=>30, :city=>"Lagos", :email=>"chiamaka@example.com", :phone=>"123-456-7890"}
# if you dont want to overwrite the values from the first hash when there are duplicate keys, you can use the merge! method instead of the merge method. The merge! method modifies the original hash in place and does not return a new hash. So if you use the merge! method, the values from the second hash will not overwrite the values from the first hash when there are duplicate keys, and the original hash will be modified to include all the key-value pairs from both hashes.
hash1.merge!(hash2)
puts hash1 # {:name=>"Ebube", :age=>30, :city=>"Lagos", :email=>"chiamaka@example.com", :phone=>"123-456-7890"}

def word_frequency(text)
  frequency = Hash.new(0) # create a new hash with a default value of 0 for any key that does not exist in the hash
  words = text.split(" ") # split the text into an array of words using the space character as the delimiter
  words.each do |word|
    frequency[word] += 1 # increment the count for each word in the frequency hash
  end
  frequency
end