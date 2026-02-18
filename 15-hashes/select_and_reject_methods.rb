# the select and reject methods for hashes work similarly to the select and reject methods for arrays, but they operate on the key-value pairs in the hash instead of the elements in an array. The select method returns a new hash containing only the key-value pairs that satisfy a given condition, while the reject method returns a new hash containing only the key-value pairs that do not satisfy the given condition.

my_hash = {
  name: "Ebube",
  age: 30,
  city: "Lagos"
}

# using select method to filter key-value pairs based on a condition
selected_hash = my_hash.select { |key, value| value.is_a?(String) }
puts selected_hash # {:name=>"Ebube", :city=>"Lagos"}

# using reject method to filter key-value pairs based on a condition
rejected_hash = my_hash.reject { |key, value| value.is_a?(String) }
puts rejected_hash # {:age=>30} 
