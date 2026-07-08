fruits = ["apple", "banana", "orange"]

def longest_fruit(arr)
    long_arr = ""
    arr.each do |fruit|
        if fruit.length > long_arr.length
            long_arr = fruit
        end
    end
    return long_arr
end

p longest_fruit(fruits)