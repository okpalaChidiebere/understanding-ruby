# we want to count up from 5 to 10
# upto is a method that needs a procedure and an argument passed to it
5.upto(10) {|currentIndex| puts "This loop is now on #{currentIndex}"}

puts

# we want to down from 6 to 0
6.downto(1) {|currentIndex| puts "Countdown: ##{currentIndex}"}

puts

# we want to count from 1 to 50 but do something on every count of 7
1.step(50, 7) do |currentIndex|
  puts "Alright!, lets go up by 7"
  puts "I' m now on ##{7}"
end