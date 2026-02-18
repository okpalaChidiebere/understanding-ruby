# Spaceship operator
# Return -1, 0 , 1 or nil


# Returns 0 if the two values are equal
p 5 <=> 5 # 0
p [1, 2, 3] <=> [1, 2, 3] # 0

# Returns -1 if the value on the left is smaller
p 5 <=> 10 # -1
p [1, 2, 4] <=> [1, 2, 10] # -1

# Returns 1 if the value on the right is smaller
p 1 <=> -1 # 1
p [1, 2, 2] <=> [1, 1, 5] # 1 ;FYI, ruby evaluates element by element. So based on the second elements of the array, the right tis less than the left

# Returns nil if the values are incomparable
p 1 <=> "-1"
p [nil, 2, 2] <=> [1, 1, 5]