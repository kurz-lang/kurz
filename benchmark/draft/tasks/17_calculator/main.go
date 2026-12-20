package main

import (
	"fmt"
	"log"
	"regexp"
	"strconv"
)

type parser struct {
	tokens []string
}

func (p *parser) peek() string {
	if len(p.tokens) == 0 {
		return ""
	}
	return p.tokens[0]
}

func (p *parser) next() string {
	token := p.peek()
	p.tokens = p.tokens[min(1, len(p.tokens)):]
	return token
}

func (p *parser) factor() float64 {
	token := p.next()
	if token == "-" {
		return -p.factor()
	}
	if token == "(" {
		value := p.sum()
		p.next()
		return value
	}
	value, err := strconv.ParseFloat(token, 64)
	if err != nil {
		log.Fatal(err)
	}
	return value
}

func (p *parser) product() float64 {
	value := p.factor()
	for p.peek() == "*" || p.peek() == "/" {
		if p.next() == "*" {
			value *= p.factor()
		} else {
			value /= p.factor()
		}
	}
	return value
}

func (p *parser) sum() float64 {
	value := p.product()
	for p.peek() == "+" || p.peek() == "-" {
		if p.next() == "+" {
			value += p.product()
		} else {
			value -= p.product()
		}
	}
	return value
}

func calculate(text string) float64 {
	p := parser{regexp.MustCompile(`[0-9.]+|[-+*/()]`).FindAllString(text, -1)}
	return p.sum()
}

func main() {
	for _, text := range []string{"2 + 3 * (4 - 1)", "10 / 4", "-(2 + 3) * 2"} {
		fmt.Printf("%.2f\n", calculate(text))
	}
}
