count = 1
puts count
puts
while count < 10
  puts count
  count += 1
end
puts
puts count

puts

letters = "a"
while letters.length < 5 # until the length is 5
  puts letters
  letters << "a" # keep shovelling a to letters string 
end


puts letters


def fizz_buzz(number)
  i = 1
  while i <= number
    if i % 3 == 0 && i % 5 == 0
      puts "FizzBuzz"
    elsif i % 3 == 0
      puts "Fizz"
    elsif i % 5 == 0
      puts "Buzz"
    else
      puts i
    end
    i += 1
  end
end

puts fizz_buzz(20)