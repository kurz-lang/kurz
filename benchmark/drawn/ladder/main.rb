WORDS = %w[cold cord card ward warm word worm corm cork core care dare dark bark bare bale ball bald bold gold
goad load lead head heal teal tell tall tail fail fall fill file fire wire wine line lime time tame came camp lamp
limp lump pump pomp romp ramp damp dame game gate late lane land sand send lend bend bond fond food fool pool poll
pole hole hope rope ripe wipe wise rise rose nose zebu onyx]

# The words that differ in one letter, for each word
def neighbours(words)
  groups = Hash.new { |hash, key| hash[key] = [] }
  words.each do |word|
    word.size.times { |i| groups[word[0...i] + "_" + word[i + 1..]] << word }
  end
  near = words.to_h { |word| [word, []] }
  groups.each_value do |group|
    group.each { |a| near[a].concat(group - [a]) }
  end
  near.transform_values(&:sort)
end

# Every word that can be reached, with the word before it
def explore(near, start)
  before = { start => nil }
  queue = [start]
  queue.each do |word|
    near[word].each do |other|
      next if before.key?(other)
      before[other] = word
      queue << other
    end
  end
  before
end

def ladder(before, word)
  path = [word]
  path.unshift(before[path.first]) while before[path.first]
  path
end

def show(near, start, finish)
  before = explore(near, start)
  if before.key?(finish)
    path = ladder(before, finish)
    puts "#{start} to #{finish} in #{path.size - 1}: #{path.join(" ")}"
  else
    puts "#{start} to #{finish}: no way"
  end
end

class Dice
  def initialize(state)
    @state = state
  end

  def below(limit)
    @state = @state * 48271 % 2147483647
    @state % limit
  end
end

near = neighbours(WORDS)
[%w[cold warm], %w[lead gold], %w[wise fool], %w[zebu onyx]].each { |start, finish| show(near, start, finish) }
seen = {}
sizes = []
WORDS.each do |word|
  next if seen.key?(word)
  group = explore(near, word)
  seen.merge!(group)
  sizes << group.size
end
puts "groups: #{sizes.sort.reverse.join(" ")}"

dice = Dice.new(3)
made = Array.new(6000) { Array.new(5) { "aeiolnrst"[dice.below(9)] }.join }.uniq
near = neighbours(made)
puts "#{made.size} made words, #{near.values.sum(&:size) / 2} pairs"
longest = []
made.first(40).each do |start|
  before = explore(near, start)
  path = ladder(before, before.keys.last)
  longest = path if path.size > longest.size
end
puts "longest: #{longest.join(" ")}"
