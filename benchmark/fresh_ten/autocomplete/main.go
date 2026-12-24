package main

import (
	"cmp"
	"fmt"
	"slices"
	"strings"
)

var syllables = strings.Fields("ka lo mi ne ru ta shi po ve da gu ri so be fa no li tu ma ze")

type Node struct {
	children map[byte]*Node
	count    int
}

type Match struct {
	word  string
	count int
}

func newNode() *Node {
	return &Node{children: map[byte]*Node{}}
}

var seed = 42

func random(limit int) int {
	seed = (seed*3877 + 29573) % 139968
	return seed * limit / 139968
}

func makeWord() string {
	word := ""
	for range 2 + random(3) {
		word += syllables[random(20)]
	}
	return word
}

func insert(root *Node, word string) {
	node := root
	for i := range len(word) {
		child := node.children[word[i]]
		if child == nil {
			child = newNode()
			node.children[word[i]] = child
		}
		node = child
	}
	node.count++
}

func collect(node *Node, word string, found *[]Match) {
	if node.count > 0 {
		*found = append(*found, Match{word, node.count})
	}
	for letter, child := range node.children {
		collect(child, word+string(letter), found)
	}
}

func complete(root *Node, prefix string) []Match {
	node := root
	for i := range len(prefix) {
		node = node.children[prefix[i]]
		if node == nil {
			return nil
		}
	}
	var found []Match
	collect(node, prefix, &found)
	slices.SortFunc(found, func(a, b Match) int {
		return cmp.Or(b.count-a.count, strings.Compare(a.word, b.word))
	})
	return found
}

func main() {
	root := newNode()
	for range 100000 {
		insert(root, makeWord())
	}
	matches, bestTotal := 0, 0
	for i := range 3000 {
		prefix := makeWord()[:4]
		found := complete(root, prefix)
		matches += len(found)
		var best []string
		for _, match := range found[:min(3, len(found))] {
			bestTotal += match.count
			best = append(best, fmt.Sprintf("%s %d", match.word, match.count))
		}
		if i < 5 {
			fmt.Printf("%s: %s\n", prefix, strings.Join(best, ", "))
		}
	}
	fmt.Println("matches", matches)
	fmt.Println("best", bestTotal)
}
