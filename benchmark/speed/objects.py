class Tree:
    def __init__(self, left=None, right=None): self.left = left; self.right = right
def make(d): return Tree() if d == 0 else Tree(make(d - 1), make(d - 1))
def count(t): return 1 + count(t.left) + count(t.right) if t.left else 1
total = 0
for i in range(40): total += count(make(15))
print(total)
