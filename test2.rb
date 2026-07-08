def count_stt(str)
    result={}
    str.each_char do |char|
        result[char] ||=0
        result[char] +=1
        end
    return result
end
puts count_stt("goat")