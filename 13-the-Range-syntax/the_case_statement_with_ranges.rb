

def calculate_test_grade(score)
  case score
# 90 to 100 is an A
  when 90..100
    "A"
    # 80 to 89 is an B
  when 80...90
    "B"
# 70 to 79 is a C
  when 70...80
    "C"
# 60 to 69 is a D
  when 60...70
    "D"
    # less than 60 is an F
  else
    "F"
  end
end