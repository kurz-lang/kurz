# Finds words that are not in the dictionary and suggests the nearest ones, with a trie and edit distances
LIMIT = 2

class Trie
  def initialize
    @next = [0] * 26 # 26 places for each node; 0 is no node
    @used = [0]      # how often the word that ends here is used
  end

  def size = @used.size

  def add(word, used)
    node = 0
    word.each_byte do |c|
      place = node * 26 + c - 97
      if @next[place] == 0
        @next[place] = @used.size
        @next.concat([0] * 26)
        @used << 0
      end
      node = @next[place]
    end
    @used[node] = used
  end

  def has?(word)
    node = 0
    word.each_byte do |c|
      node = @next[node * 26 + c - 97]
      return false if node == 0
    end
    @used[node] > 0
  end

  def suggest(word)
    found = [] # [distance, -used, word]
    visit(0, "", word.bytes.map { |c| c - 97 }, (0..word.size).to_a, found)
    found.sort.first(3).map(&:last)
  end

  private

  # row has the distances between the text of this node and each start of the word
  def visit(node, text, word, row, found)
    found << [row[-1], -@used[node], text] if @used[node] > 0 && row[-1] <= LIMIT
    26.times do |letter|
      child = @next[node * 26 + letter]
      next if child == 0
      last = nearest = row[0] + 1
      below = [last]
      word.each_with_index do |c, i|
        last = [row[i + 1] + 1, last + 1, c == letter ? row[i] : row[i] + 1].min
        below << last
        nearest = last if last < nearest
      end
      visit(child, text + (letter + 97).chr, word, below, found) if nearest <= LIMIT
    end
  end
end

trie = Trie.new
lines = File.readlines(ARGV[0], chomp: true)
middle = lines.index("=====")
lines[...middle].each do |line|
  word, used = line.split
  trie.add(word, used.to_i)
end

wrong = Hash.new(0)
total = 0
lines[middle + 1..].each.with_index(1) do |line, number|
  line.split.each do |word|
    total += 1
    next if trie.has?(word)
    unless wrong.key?(word)
      best = trie.suggest(word)
      puts "line #{number}: #{word} -> #{best.empty? ? "no idea" : best.join(", ")}"
    end
    wrong[word] += 1
  end
end
puts "#{total} words, #{wrong.values.sum} wrong, #{wrong.size} different, #{trie.size} nodes"
wrong.sort_by { |word, count| [-count, word] }.first(5).each { |word, count| puts "  #{word} #{count}" }
