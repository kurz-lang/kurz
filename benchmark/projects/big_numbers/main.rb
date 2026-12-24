# Arithmetic with big whole numbers, written by hand: lists of parts below 10000, the smallest part first
BASE = 10000

def trim(parts)
  parts.pop while parts.size > 1 && parts[-1] == 0
  parts
end

def add(a, b)
  a, b = b, a if a.size < b.size
  carry = 0
  result = a.each_with_index.map do |part, i|
    carry += part + (b[i] || 0)
    carry, digit = carry.divmod(BASE)
    digit
  end
  result << carry if carry > 0
  result
end

# a - b, where a is not smaller than b
def subtract(a, b)
  borrow = 0
  trim(a.each_with_index.map do |part, i|
    part -= borrow + (b[i] || 0)
    borrow = part < 0 ? 1 : 0
    part + BASE * borrow
  end)
end

def multiply(a, b)
  result = [0] * (a.size + b.size)
  a.each_with_index do |x, i|
    carry = 0
    b.each_with_index do |y, j|
      carry += result[i + j] + x * y
      result[i + j] = carry % BASE
      carry /= BASE
    end
    result[i + b.size] = carry
  end
  trim(result)
end

def divide(a, small)
  result, rest = [0] * a.size, 0
  (a.size - 1).downto(0) do |i|
    rest = rest * BASE + a[i]
    result[i] = rest / small
    rest %= small
  end
  trim(result)
end

def power(a, times)
  result = [1]
  while times > 0
    result = multiply(result, a) if times.odd?
    a = multiply(a, a)
    times /= 2
  end
  result
end

def text(a) = a[-1].to_s + a[...-1].reverse.map { |part| format("%04d", part) }.join
def factorial(n) = (2..n).reduce([1]) { |result, i| multiply(result, [i]) }

def fibonacci(n)
  a, b = [0], [1]
  n.times { a, b = b, add(a, b) }
  a
end

# The arctangent of 1/x, times one
def arctangent(x, one)
  term = divide(one, x)
  total, n, is_minus = term, 1, false
  while term != [0]
    term = divide(term, x * x)
    n += 2
    is_minus = !is_minus
    part = divide(term, n)
    total = is_minus ? subtract(total, part) : add(total, part)
  end
  total
end

def pi(digits)
  one = power([10], digits + 8)
  text(subtract(multiply(arctangent(5, one), [16]), multiply(arctangent(239, one), [4])))[..digits]
end

def show(name, number)
  puts "#{name}: #{number.size} digits, sum #{number.each_char.sum(&:to_i)}, #{number[...20]}...#{number[-20..]}"
end

show("900!", text(factorial(900)))
show("fibonacci 6000", text(fibonacci(6000)))
show("7^3000", text(power([7], 3000)))
show("pi", pi(1000))
pi(300)[1..].scan(/.{50}/) { |line| puts line.scan(/.{10}/).join(" ") }
left = multiply(factorial(60), power([3], 100))
right = add(subtract(left, fibonacci(300)), fibonacci(300))
puts "#{left == right ? "same" : "different"} #{text(divide(left, 9999))}"
