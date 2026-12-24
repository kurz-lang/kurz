package main

import (
	"container/heap"
	"fmt"
	"maps"
	"slices"
	"strings"
)

type Node struct {
	count, order int
	letter       byte
	left, right  *Node
}

type Heap []*Node

func (h Heap) Len() int { return len(h) }
func (h Heap) Less(i, j int) bool {
	if h[i].count != h[j].count {
		return h[i].count < h[j].count
	}
	return h[i].order < h[j].order
}
func (h Heap) Swap(i, j int) { h[i], h[j] = h[j], h[i] }
func (h *Heap) Push(x any)   { *h = append(*h, x.(*Node)) }
func (h *Heap) Pop() any {
	last := len(*h) - 1
	node := (*h)[last]
	*h = (*h)[:last]
	return node
}

func makeText(length int) string {
	seed := 42
	text := make([]byte, length)
	for i := range text {
		seed = (seed*3877 + 29573) % 139968
		a := seed % 26
		seed = (seed*3877 + 29573) % 139968
		b := seed % 26
		text[i] = byte('a' + min(a, b))
	}
	return string(text)
}

func buildTree(counts map[byte]int, letters []byte) *Node {
	nodes := &Heap{}
	for i, letter := range letters {
		heap.Push(nodes, &Node{count: counts[letter], order: i, letter: letter})
	}
	order := nodes.Len()
	for nodes.Len() > 1 {
		left := heap.Pop(nodes).(*Node)
		right := heap.Pop(nodes).(*Node)
		heap.Push(nodes, &Node{count: left.count + right.count, order: order, left: left, right: right})
		order++
	}
	return (*nodes)[0]
}

func fillCodes(node *Node, code string, codes map[byte]string) {
	if node.left == nil {
		codes[node.letter] = code
		return
	}
	fillCodes(node.left, code+"0", codes)
	fillCodes(node.right, code+"1", codes)
}

func decode(bits string, root *Node) string {
	var text strings.Builder
	node := root
	for i := range len(bits) {
		if bits[i] == '0' {
			node = node.left
		} else {
			node = node.right
		}
		if node.left == nil {
			text.WriteByte(node.letter)
			node = root
		}
	}
	return text.String()
}

func main() {
	text := makeText(1000000)
	counts := map[byte]int{}
	for i := range len(text) {
		counts[text[i]]++
	}
	letters := slices.Sorted(maps.Keys(counts))
	root := buildTree(counts, letters)
	codes := map[byte]string{}
	fillCodes(root, "", codes)
	var out strings.Builder
	for i := range len(text) {
		out.WriteString(codes[text[i]])
	}
	bits := out.String()
	for _, letter := range letters {
		fmt.Println(string(letter), counts[letter], codes[letter])
	}
	fmt.Println("bits", len(bits))
	same := "no"
	if decode(bits, root) == text {
		same = "yes"
	}
	fmt.Println("same", same)
}
