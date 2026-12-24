package main

import (
	"fmt"
	"slices"
	"strconv"
	"unicode"
)

const rows = 200

type State int

const (
	New State = iota
	Busy
	Bad
	Done
)

type Cell struct {
	formula string
	state   State
	value   int
}

type Sheet struct {
	cells map[string]*Cell
	names []string
}

func (s *Sheet) set(name, formula string) {
	if s.cells[name] == nil {
		s.names = append(s.names, name)
	}
	s.cells[name] = &Cell{formula: formula}
}

func (s *Sheet) clear() {
	for _, cell := range s.cells {
		cell.state = New
	}
}

func (s *Sheet) get(name string) *Cell {
	cell := s.cells[name]
	switch cell.state {
	case New:
		cell.state = Busy
		parser := Parser{sheet: s, text: cell.formula}
		cell.value = parser.sum()
		cell.state = Done
		if parser.bad {
			cell.state = Bad
		}
	case Busy:
		cell.state = Bad
	}
	return cell
}

type Parser struct {
	sheet *Sheet
	text  string
	pos   int
	bad   bool
}

func (p *Parser) peek() byte {
	if p.pos < len(p.text) {
		return p.text[p.pos]
	}
	return 0
}

func (p *Parser) sum() int {
	total := p.product()
	for p.peek() == '+' || p.peek() == '-' {
		sign := p.peek()
		p.pos++
		value := p.product()
		if sign == '+' {
			total += value
		} else {
			total -= value
		}
	}
	return total
}

func (p *Parser) product() int {
	total := p.atom()
	for p.peek() == '*' {
		p.pos++
		total *= p.atom()
	}
	return total
}

func (p *Parser) atom() int {
	if p.peek() == '(' {
		p.pos++
		value := p.sum()
		p.pos++
		return value
	}
	word := p.word()
	if unicode.IsDigit(rune(word[0])) {
		return toInt(word)
	}
	if p.peek() == '(' {
		p.pos++
		return p.call(word)
	}
	return p.read(word)
}

func (p *Parser) word() string {
	start := p.pos
	for unicode.IsLetter(rune(p.peek())) || unicode.IsDigit(rune(p.peek())) {
		p.pos++
	}
	return p.text[start:p.pos]
}

func (p *Parser) read(name string) int {
	cell := p.sheet.get(name)
	if cell.state == Bad {
		p.bad = true
	}
	return cell.value
}

func (p *Parser) call(function string) int {
	first := p.word()
	p.pos++
	last := p.word()
	p.pos++
	var values []int
	for column := first[0]; column <= last[0]; column++ {
		for row := toInt(first[1:]); row <= toInt(last[1:]); row++ {
			values = append(values, p.read(cellName(column, row)))
		}
	}
	switch function {
	case "SUM":
		total := 0
		for _, value := range values {
			total += value
		}
		return total
	case "MAX":
		return slices.Max(values)
	}
	return slices.Min(values)
}

func toInt(text string) int {
	number, _ := strconv.Atoi(text)
	return number
}

func cellName(column byte, row int) string {
	return string(column) + strconv.Itoa(row)
}

func makeFormula(column, row int) string {
	if column == 0 {
		return strconv.Itoa(row * 37 % 101)
	}
	before := 'A' + column - 1
	kind := (column + row) % 4
	switch {
	case kind == 0 && row > 1:
		return fmt.Sprintf("%c%d+%c%d", before, row, before, row-1)
	case kind == 1:
		return fmt.Sprintf("MAX(A%d:%c%d)-MIN(A%d:%c%d)+%d", row, before, row, row, before, row, column)
	case kind == 2:
		return fmt.Sprintf("SUM(A1:A%d)-%c%d", row, before, row)
	}
	return fmt.Sprintf("(%c%d+3)*2-A%d", before, row, row)
}

func main() {
	sheet := &Sheet{cells: map[string]*Cell{}}
	for column := range 26 {
		for row := 1; row <= rows; row++ {
			sheet.set(cellName(byte('A'+column), row), makeFormula(column, row))
		}
	}
	sheet.set("X9", "Y9+1")
	sheet.set("Y9", "X9*2")
	checksum, total, errors := 0, 0, 0
	for round := range 30 {
		sheet.set("A1", strconv.Itoa(round*10))
		sheet.clear()
		total, errors = 0, 0
		for _, name := range sheet.names {
			cell := sheet.get(name)
			if cell.state == Bad {
				errors++
			} else {
				total += cell.value
			}
		}
		checksum = (checksum*31 + max(total, -total)) % 1000007
	}
	fmt.Println("last total", total)
	fmt.Println("errors", errors)
	fmt.Println("checksum", checksum)
	for _, name := range []string{"A1", "E7", "M100", "Z200", "X9", "Z9"} {
		cell := sheet.get(name)
		if cell.state == Bad {
			fmt.Println(name, "CYCLE")
		} else {
			fmt.Println(name, cell.value)
		}
	}
}
