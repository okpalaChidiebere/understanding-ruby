story = "Once upon a time"

# from the beginning of the string
puts story[0] # O
puts story[1] # n
p story[100]  # nil
puts story[0, 5] # `Once `

puts

# starts from the end
puts story[-1] # e
puts story[-2] # m
puts story[-11, 4] #start 7 characters from the end of string and pull out the next 5 so we get `upon`
p story[-100] # nil

puts 

# slice works thesame way
puts story.slice(-1) # e
puts story.slice(-2) # m
p story.slice(-100) # nil
puts story.slice(0, 5) # `Once ` 
puts story.slice(0..4) # `Once `. Note that the last index is inclusive when we use the Range syntax.
puts story.slice(0...4) # `Once`. Note that the last index is exclusive when we use the Range syntax. So we get the first 4 characters of the string, which is `Once` without the space at the end.

puts 

# You can REPLACE characters as well
fact = "I love blueberry pie"

fact[0] = "They"
puts fact # They love blueberry pie

fact[10,4] = "rasp" # or you can do fact[10..13] = "rasp"
puts fact # They love raspberry pie

# You can ADD characters using insert
fact.insert(20, "and blueberry ")
puts fact # They love raspberry and blueberry pie



def longest_word(string)
    longest = ""
    string.split.each do |word|
        longest = word if word.length >= longest.length
    end
    longest
end