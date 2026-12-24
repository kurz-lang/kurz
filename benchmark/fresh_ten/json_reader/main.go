package main

import (
	"fmt"
	"strconv"
	"strings"
)

var seed = 42

func random(limit int) int {
	seed = (seed*3877 + 29573) % 139968
	return seed * limit / 139968
}

func makeJSON(count int) string {
	var records []string
	for i := range count {
		name := fmt.Sprintf("user%d", i)
		if i%10 == 0 {
			name = fmt.Sprintf(`the \"%d\"`, i)
		}
		score := random(1000) - 500
		var tags []string
		for range random(4) {
			tags = append(tags, fmt.Sprintf(`"t%d"`, random(50)))
		}
		active := random(2) == 1
		boss := "null"
		if i%3 != 0 {
			boss = fmt.Sprintf(`{"id": %d, "since": %d}`, random(i), 1990+random(30))
		}
		records = append(records, fmt.Sprintf(`{"id": %d, "name": "%s", "score": %d, "tags": [%s], "active": %t, "boss": %s}`,
			i, name, score, strings.Join(tags, ", "), active, boss))
	}
	return "[" + strings.Join(records, ", ") + "]"
}

type Field struct {
	key   string
	value any
}

type Parser struct {
	text string
	pos  int
}

func (p *Parser) skipSpaces() {
	for p.text[p.pos] == ' ' {
		p.pos++
	}
}

func (p *Parser) value() any {
	p.skipSpaces()
	switch p.text[p.pos] {
	case '[':
		return p.list()
	case '{':
		return p.object()
	case '"':
		return p.str()
	case 't':
		p.pos += 4
		return true
	case 'f':
		p.pos += 5
		return false
	case 'n':
		p.pos += 4
		return nil
	}
	return p.number()
}

func (p *Parser) list() []any {
	var items []any
	p.pos++
	p.skipSpaces()
	for p.text[p.pos] != ']' {
		items = append(items, p.value())
		p.skipSpaces()
		if p.text[p.pos] == ',' {
			p.pos++
		}
	}
	p.pos++
	return items
}

func (p *Parser) object() []Field {
	var fields []Field
	p.pos++
	p.skipSpaces()
	for p.text[p.pos] != '}' {
		p.skipSpaces()
		key := p.str()
		p.skipSpaces()
		p.pos++
		fields = append(fields, Field{key, p.value()})
		p.skipSpaces()
		if p.text[p.pos] == ',' {
			p.pos++
		}
	}
	p.pos++
	return fields
}

func (p *Parser) str() string {
	var out strings.Builder
	p.pos++
	for p.text[p.pos] != '"' {
		if p.text[p.pos] == '\\' {
			p.pos++
		}
		out.WriteByte(p.text[p.pos])
		p.pos++
	}
	p.pos++
	return out.String()
}

func (p *Parser) number() int {
	start := p.pos
	if p.text[p.pos] == '-' {
		p.pos++
	}
	for p.text[p.pos] >= '0' && p.text[p.pos] <= '9' {
		p.pos++
	}
	number, _ := strconv.Atoi(p.text[start:p.pos])
	return number
}

type Stats struct {
	values, total, letters, depth int
}

func (s *Stats) add(value any, depth int) {
	s.values++
	s.depth = max(s.depth, depth)
	switch v := value.(type) {
	case int:
		s.total += v
	case string:
		s.letters += len(v)
	case []any:
		for _, item := range v {
			s.add(item, depth+1)
		}
	case []Field:
		for _, field := range v {
			s.add(field.value, depth+1)
		}
	}
}

func quote(text string) string {
	return `"` + strings.ReplaceAll(text, `"`, `\"`) + `"`
}

func toJSON(value any) string {
	switch v := value.(type) {
	case nil:
		return "null"
	case string:
		return quote(v)
	case []any:
		var parts []string
		for _, item := range v {
			parts = append(parts, toJSON(item))
		}
		return "[" + strings.Join(parts, ", ") + "]"
	case []Field:
		var parts []string
		for _, field := range v {
			parts = append(parts, quote(field.key)+": "+toJSON(field.value))
		}
		return "{" + strings.Join(parts, ", ") + "}"
	}
	return fmt.Sprint(value)
}

func main() {
	text := makeJSON(30000)
	parser := Parser{text: text}
	data := parser.value()
	var stats Stats
	stats.add(data, 1)
	fmt.Println("size", len(text))
	fmt.Println("values", stats.values)
	fmt.Println("depth", stats.depth)
	fmt.Println("total", stats.total)
	fmt.Println("letters", stats.letters)
	fmt.Println(toJSON(data.([]any)[10]))
	same := "no"
	if toJSON(data) == text {
		same = "yes"
	}
	fmt.Println("same", same)
}
