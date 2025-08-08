def substrings(string, list)
  # making my input string match case with dictionary
  l_string = string.downcase

  result = list.reduce(Hash.new(0)) do |count, word|
    # scan return a list of matched words, meaning if length is 0 none was found
    get_match = l_string.scan(word).length
    count[word] = get_match if get_match > 0
    count
  end

  return result
end

dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

puts substrings("below", dictionary)
puts substrings("Howdy partner, sit down! How's it going?", dictionary)
