require_relative 'Password'

class Student
  include Password
  attr_accessor :first_name, :last_name, :password
  attr_reader :email
  #this definition is not required again
  # @first_name
  # @last_name

  #This will not work as this is class definition and not object
  #need to write setter
  #@email = "s.gmail.com"

  def set_email
    @email = "1@gmail.com"
  end

  def initialize(firstname, lastname , password)
    @first_name = firstname
    @last_name = lastname
    @password = password
  end

  # def first_name=(name)
  #   @first_name = name
  # end

  # def first_name
  #   @first_name
  # end

  #can override to_s
  def to_s
    "FirstName: #{first_name}, LastName: #{last_name}"
  end
end

student1 = Student.new("Tulasi","Sree","123")
student2 = Student.new("Pavan","Kumar","1234")
#puts student #to_s is called and tulasi object is printed

# student.first_name= "Tulasi"
# student.last_name= "Sree"
student1.set_email

puts student1
puts student2
puts student1.email

student1.last_name = student2.last_name
puts "student1 lastname is altered"
puts student1

hp = student1.create_hash_digest(student1.password)
puts hp