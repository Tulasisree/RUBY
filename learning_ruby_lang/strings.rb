#notes 3

s = "Tulasi"
puts s

x = 10
s = x.to_s
puts s

puts s.nil?

#replaces substring
s = "My name is Hello"
s = s.sub("Hello","Tulasi")
puts s

#variable pass by reference
x = "hello"
y = x
x = "sydney"
puts "x is #{x} \ny is #{y}"

#taking input
puts "Enter a num to * 2"
x = gets.chomp.to_i #convert string to int
puts "#{x} * 2 = #{x*2}"

puts "first name?"
f = gets.chomp
puts "last_name?"
l = gets.chomp
name = f+" " +l
puts "#{name}"
puts "#{name.reverse}"
puts "#{name.length}"

