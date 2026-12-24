# A template engine: {{ value|filter }}, {% for x in list %}, {% if value %}, {% else %}, {% end %}
Node = Struct.new(:kind, :text, :path, :filters, :body, :other, keyword_init: true)

class Template
  def initialize(source)
    # [value, tag, text], where two of the three are nil
    @parts = source.scan(/\{\{\s*(.*?)\s*\}\}|\{%\s*(.*?)\s*%\}|((?:[^{]|\{[^{%])+)/m)
    @pos = 0
    @nodes = block
  end

  # The nodes up to an else, an end, or the end of the template
  def block
    nodes = []
    while @pos < @parts.size
      value, tag, text = @parts[@pos]
      break if %w[else end].include?(tag)
      @pos += 1
      if text then nodes << Node.new(kind: :text, text: text)
      elsif value
        path, *filters = value.split("|")
        nodes << Node.new(kind: :value, path: path.split("."), filters: filters)
      else
        words = tag.split
        body, other = block, []
        if @parts[@pos][1] == "else"
          @pos += 1
          other = block
        end
        @pos += 1
        case words[0]
        when "for" then nodes << Node.new(kind: :for, text: words[1], path: words[3].split("."), body: body)
        when "if" then nodes << Node.new(kind: :if, path: words[1].split("."), body: body, other: other)
        else raise "unknown tag #{tag}"
        end
      end
    end
    nodes
  end

  def fill(data)
    out = +""
    render(@nodes, [data], out)
    out
  end

  private

  def look_up(path, scopes)
    first, *others = path
    i = scopes.rindex { |scope| scope.key?(first) }
    return "" unless i
    others.reduce(scopes[i][first]) { |value, name| value.fetch(name, "") }
  end

  def filter(name, text)
    case name
    when "upper" then text.upcase
    when "escape" then text.gsub(/[&<>]/, "&" => "&amp;", "<" => "&lt;", ">" => "&gt;")
    when "money" then format("%d.%02d", *text.to_i.divmod(100))
    end
  end

  def render(nodes, scopes, out)
    nodes.each do |node|
      case node.kind
      when :text then out << node.text
      when :value then out << node.filters.reduce(look_up(node.path, scopes)) { |value, name| filter(name, value) }
      when :for
        look_up(node.path, scopes).each.with_index(1) do |item, i|
          render(node.body, scopes + [{ node.text => item, "index" => i.to_s }], out)
        end
      else
        value = look_up(node.path, scopes)
        render(value.empty? || value == "0" ? node.other : node.body, scopes, out)
      end
    end
  end
end

class SmallRandom
  def initialize(seed) = @state = seed

  def below(limit)
    @state = @state * 16807 % 2147483647
    @state % limit
  end
end

NAMES = ["Tea & cake", "Lamp", "Chair <new>", "Blue pen", "Desk", "Cup", "Map", "Radio"]
TAGS = %w[new sale eco gift]

def make_product(random)
  {
    "name" => NAMES[random.below(NAMES.size)],
    "price" => (random.below(9000) + 100).to_s,
    "stock" => random.below(5).to_s,
    "tags" => Array.new(random.below(3)) { TAGS[random.below(TAGS.size)] }
  }
end

def make_shop(random, sections, products)
  {
    "title" => "Shop #{random.below(1000)}",
    "owner" => "Ana",
    "sections" => Array.new(sections) do |i|
      { "name" => "Part <#{i}>", "products" => Array.new(random.below(products)) { make_product(random) } }
    end
  }
end

template = Template.new(File.read(ARGV[0]))
puts template.fill(make_shop(SmallRandom.new(7), 3, 4)), ""
size = check = 0
(1..60).each do |seed|
  page = template.fill(make_shop(SmallRandom.new(seed), 20, 30))
  size += page.size
  page.each_byte { |byte| check = (check * 31 + byte) % 1000000007 }
end
puts "60 pages, #{size} letters, check #{check}"
