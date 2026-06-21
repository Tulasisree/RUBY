#notes 4

puts 10/4 #gives integer
puts 10.to_f/4 #convert one of them to float

puts "-"*20

20.times{print "-"}; puts
20.times{print rand(10); print " "} #20 random numbers btwn 0 to 10
puts

puts 20.even?
puts 10.odd?

#comparison op
puts "----Comparison op----"
puts 10 == "10".to_f #doesnt compare types
puts 10.eql?(10.0) #compares types 