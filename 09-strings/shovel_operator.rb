wweName = "Stone Cold "
mainName = "Steve Austin"

# shorthand for wweName = wweName + mainName
wweName += mainName

puts wweName

puts

# using shovel operator

mWweName = "Stone Cold "
mMainName = "Steve Austin"

mWweName << mMainName
puts mWweName # Stone Cold Steve Austin

# you can keep adding like

mWweName << " WWE Champion" << " Glass breaking"
puts mWweName
