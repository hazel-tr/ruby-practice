module Walkable
  def walk
    puts "Walk"
  end
end

module Swimmable
  def swim
    puts "Swim"
  end
end

module Flyable
  def fly
    puts "Fly"
  end
end

class Dog
    include Walkable
    include Swimmable
    include Flyable
end

dog = Dog.new
dog.walk
dog.swim
dog.fly