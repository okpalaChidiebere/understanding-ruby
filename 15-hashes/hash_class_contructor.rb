# you can pass a block to the Hash.new method to specify a default value for keys that don't exist in the hash. The block will be called with the hash and the missing key as arguments, allowing you to set a default value based on the key.

nfl_team_roster = Hash.new do |hash, key|
  hash[key] = "Unknown Player"
end


puts nfl_team_roster["Tom Brady"] # Unknown Player because there is no key called "Tom Brady" in the hash, so the block we provided to the Hash.new method is called and it sets the default value for that key to "Unknown Player". So when we try to access the key "Tom Brady", we get the default value instead of nil.


nfl_team_roster["Derrick Henry"] = "Running Back"
puts nfl_team_roster["Derrick Henry"] # Running Back because we have a key called "Derrick Henry" in the hash with the value "Running Back", so when we try to access the key "Derrick Henry", we get the value associated with that key in the hash instead of the default value.


# there is a block procedure to use if your values will be an array

nfl_team_roster_with_array_values = Hash.new do |hash, key|
    my_array = []
    hash[key] = my_array
    my_array # we return a new array as the default value for the missing key in the hash. So when we try to access a key that does not exist in the hash, we get a new array as the default value instead of nil. This allows us to easily add values to the array for that key without having to check if the key exists in the hash first. If we did not use a block to set a default value for missing keys in the hash, we would have to check if the key exists in the hash before trying to add values to it, which would make our code more verbose and less efficient.
end

puts nfl_team_roster_with_array_values["Tom Brady"] # [] because there is no key called "Tom Brady" in the hash, so the block we provided to the Hash.new method is called and it sets the default value for that key to an empty array. So when we try to access the key "Tom Brady", we get the default value which is an empty array.

nfl_team_roster_with_array_values["Tom Brady"] << "Quarterback"
puts nfl_team_roster_with_array_values["Tom Brady"] # ["Quarterback"] because we have a key called "Tom Brady" in the hash with the value ["Quarterback"], so when we try to access the key "Tom Brady", we get the value associated with that key in the hash instead of the default value.    