class Student
    attr_reader :name
    attr_writer :name

  def initialize(name, age)
    @name = name
    @age = age
  end

  def self.walk
    puts "I can walk"
    end

    def self.swim
      puts "I can swim"
    end

  def introduce
    puts "My name is #{@name}"
    puts "I'm #{@age} years old"
  end

end

Student.walk
student = Student.new("Hazel", 21)
student.introduce

student.name = "Alice"
puts student.name