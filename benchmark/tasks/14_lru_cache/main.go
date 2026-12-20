package main

import (
	"container/list"
	"fmt"
)

type entry struct {
	key   string
	value int
}

type Cache struct {
	size  int
	order *list.List
	items map[string]*list.Element
}

func NewCache(size int) *Cache {
	return &Cache{size, list.New(), map[string]*list.Element{}}
}

func (c *Cache) Get(key string) (int, bool) {
	element, ok := c.items[key]
	if !ok {
		return 0, false
	}
	c.order.MoveToFront(element)
	return element.Value.(entry).value, true
}

func (c *Cache) Put(key string, value int) {
	if element, ok := c.items[key]; ok {
		element.Value = entry{key, value}
		c.order.MoveToFront(element)
		return
	}
	c.items[key] = c.order.PushFront(entry{key, value})
	if len(c.items) > c.size {
		oldest := c.order.Remove(c.order.Back()).(entry)
		delete(c.items, oldest.key)
	}
}

func show(value int, ok bool) {
	if ok {
		fmt.Println(value)
	} else {
		fmt.Println("none")
	}
}

func main() {
	cache := NewCache(2)
	cache.Put("a", 1)
	cache.Put("b", 2)
	show(cache.Get("a"))
	cache.Put("c", 3)
	show(cache.Get("b"))
	show(cache.Get("c"))
}
