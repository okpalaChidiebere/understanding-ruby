def rate_my_food(food)
  # if food == "Sushi"
  #     "Awesome!. My Favorite food!"
  # elsif food == "Steak"
  #   "Delicious. Pass the sauce!"
  # elsif food == "Burritos"
  #   "I don't like it!"
  # else
  #   "Don't know what food item"
  # end

  case food
    when "Steak"
      "Delicious. Pass the sauce!"
    when  "Sushi" then "Awesome!. My Favorite food!" # you can also put the code on the same line as the when statement if its a simple statement like this or one line code. This is just a stylistic choice. Just make sure to use the `then` keyword if you want to put the code on the same line as the when statement.
    when  "Burritos"
      "I don't like it!"
    # else "Don't know what food item". # this one line else statement is also valid but its not as common as the multi line else statement. So its better to use the multi line else statement for readability and consistency with the rest of the code.
    else # default
      "Don't know what food item"
  end
  

  #Note: Ruby does return that last executed line of code from a function explicitly.
  # EG if here has more logic after this case statement, ruby will run those
end


puts rate_my_food("Sushi")