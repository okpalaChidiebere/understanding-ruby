

empty_hash = {} # empty hash literal syntax
p empty_hash # {}
puts empty_hash.class # Hash

puts

# you can also create a hash using the Hash class constructor
another_empty_hash = Hash.new
p another_empty_hash # {}
puts another_empty_hash.class # Hash

puts

# you can also create a hash with default values using the Hash class constructor
hash_with_default_value = Hash.new("default value")
p hash_with_default_value # {}
puts hash_with_default_value["key that does not exist"] # default value. This is the default value we set when we created the hash. So when we try to access a key that does not exist in the hash, we get the default value instead of nil.

# example of a nfl rouster using a hash. The keys of the hash are the player names and the values of the hash are the player positions.
# the keys of a hash can be any object in Ruby, but they are usually strings or symbols. The values of a hash can also be any object in Ruby, but they are usually strings or numbers. A key must be unique in a hash, but values can be duplicated. So you can have multiple keys with the same value in a hash, but you cannot have multiple keys with the same key in a hash. If you try to create a hash with duplicate keys, the last key will overwrite the previous key and its value. So you will only have one key-value pair in the hash for that key.
nfl_roster = {
  "Tom Brady" => "Quarterback",
  "Derrick Henry" => "Running Back",
  "Davante Adams" => "Wide Receiver",
  "Travis Kelce" => "Tight End",
}
puts nfl_roster.length # 4
puts nfl_roster["Tom Brady"] # Quarterback
puts nfl_roster["Not Exist"] # nil because there is no key called "Not Exist" in the hash

# fetch method for hashes. This is similar to the fetch method for arrays. The fetch method for hashes takes a key as an argument and returns the value associated with that key in the hash. If the key does not exist in the hash, it will return nil or a default value if you provide one as a second argument to the fetch method.
puts nfl_roster.fetch("Tom Brady") # Quarterback
puts nfl_roster.fetch("Not Exist") # throw an error exception because there is no key called "Not Exist" in the hash, so the fetch method does not know what value to return and it throws an error exception. So your code will crash if you don't catch this error or handle it gracefully.
puts nfl_roster.fetch("Not Exist", "Default Value") # Default Value because there is no key called "Not Exist" in the hash, so the fetch method returns the default value we provided as the second argument. If we did not provide a default value, it would return nil instead.

# adding new key-value pair to a hash
nfl_roster["Aaron Rodgers"] = "Quarterback"

def hash_from_arrays(array1, array2)
  hash = {}
  array1.each_with_index do |key, index|
    hash[key] = array2[index]
  end
  hash
end

# iterating over a hash using each method
nfl_roster.each do |player, position|
  puts "#{player} plays as a #{position}"
end

#iterating over a hash using each_key method
nfl_roster.each_key do |player|
  puts "Player: #{player}"
end

# iterating over a hash using each_value method
nfl_roster.each_value do |position|
  puts "Position: #{position}"
end
# get all the keys of a hash using the keys method
players = nfl_roster.keys
p players # ["Tom Brady", "Derrick Henry", "Davante Adams", "Travis Kelce", "Aaron Rodgers"]

# get all the values of a hash using the values method
positions = nfl_roster.values
p positions # ["Quarterback", "Running Back", "Wide Receiver", "Tight End", "Quarterback"]


#checking for hash inclusion using the include? method. This method checks if a key exists in the hash and returns true or false.
puts nfl_roster.include?("Tom Brady") # true
puts nfl_roster.include?("Not Exist") # false
puts nfl_roster.include?("Quarterback") # false because the include? method checks for keys in the hash, not values. So it will return false even though "Quarterback" is a value in the hash, it is not a key in the hash.


# deleting a key-value pair from a hash using the delete method. This method takes a key as an argument and deletes the key-value pair associated with that key from the hash. It returns the value associated with the deleted key, or nil if the key was not found in the hash.
deleted_value = nfl_roster.delete("Tom Brady")
puts deleted_value # Quarterback because that is the value associated with the key "Tom Brady" in the hash. So when we delete the key-value pair associated with "Tom Brady", it returns the value "Quarterback".
puts nfl_roster.include?("Tom Brady") # false because we deleted the key-value pair associated with "Tom Brady" from the hash, so it no longer exists in the hash.