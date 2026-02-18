#  `next` keyword allows us to move to the next iteration of a loop. So if you want to skip a current iteration of a loop, you use next keyword
#  `break` keyword is used to stop a loop at any of iteration
  
money_sentence = "I love $ in the morning, $ in the afternoon and $ in the night"
i = 0
length = money_sentence.length

while i < length
  if money_sentence[i] != "$"
    i += 1
    next  # skip this inetration
  end

  # at this point we are sure that we are at an index with the `$` character
  puts "Found $ at index#{i}"
  i += 1

  # uncomment this if you want to break out the loop after the first occurance of the `$`
  # break
end