def substrings(text, dictionary)
  result = {}

  text = text.downcase

  dictionary.each do |word|
    count = text.scan(word).length
    result[word] = count if count > 0
  end

  result
end

array_ = ["gopal", "gopal", "ujjal", "ujjal", "ujjal", "Manaranjan", "Manaranjan", "Manaranjan", "Manaranjan"]
puts substrings("gopal", array_)