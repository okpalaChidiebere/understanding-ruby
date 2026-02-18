# recursion is when a method calls itself
# A recursion MUST have a base case. A condition that tells the recursion to stop
# 
#Eg: 5! = 5 * 4 * 3 * 2 * 1
# 5 * 4!
#     4 * 3!
#         3 * 2!
#             2 * 1!
# where
# 4! = 4 * 3 * 2 * 1 
# 3! = 3 * 2 * 1 
# 2! = 2 * 1 
# 1! = 1             
#             
# factorial(5)
#   5 * factorial(4)
#     4 * factorial(3)
#       3 * factorial(2)
#         2 * factorial(1)
#           1     



def factorial(number)
  return 1 if number == 1
  number * factorial(number - 1)
end

puts factorial(5)

puts


# reverse("straw")
#   w * reverse("stra")
#     a * reverse("str")
#       r * reverse("st")
#         t * reverse("s")
#           s

def reverse(text)
  return text if text.length == 1
  last_character = text[-1] #eg. w
  remaining_chars = text[0, text.length - 1] #eg. "stra"
  last_character + reverse(remaining_chars) #eg. w * reverse("stra")
end

puts reverse "straw" # => warts
