# In Ruby, Falsy values are ONLY false and nil; any other values will be truthy

#truthy
if -3 
  puts "here -3"
end

#truthy
if 0
  puts "here 0"
end

#falsy
if false 
  puts "here"
end

#truthy; this works but you will get a warning. Trying to use a literal string as a condition
if "here" 
  puts "here String"
end

#falsy
if nil
  puts "here nil"
end