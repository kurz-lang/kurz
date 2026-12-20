package main

import (
	"encoding/json"
	"errors"
	"fmt"
	"log"
	"os"
	"strings"
)

type Person struct {
	Name  string
	Age   int
	Email string
}

func (p Person) check() error {
	switch {
	case p.Name == "":
		return errors.New("name is required")
	case p.Age < 0:
		return errors.New("age must be at least 0")
	case !strings.Contains(p.Email, "@"):
		return errors.New("email must contain @")
	}
	return nil
}

func main() {
	data, err := os.ReadFile("people.json")
	if err != nil {
		log.Fatal(err)
	}
	var people []Person
	if err := json.Unmarshal(data, &people); err != nil {
		log.Fatal(err)
	}
	valid := 0
	for i, person := range people {
		if err := person.check(); err != nil {
			fmt.Printf("row %d: %v\n", i+1, err)
		} else {
			valid++
		}
	}
	fmt.Println("valid:", valid)
}
