package main

import (
	"encoding/json"
	"errors"
	"fmt"
	"io/fs"
	"log"
	"os"
	"strconv"
)

type Todo struct {
	Text string
	Done bool
}

func main() {
	var todos []Todo
	data, err := os.ReadFile("todos.json")
	if err == nil {
		err = json.Unmarshal(data, &todos)
	}
	if err != nil && !errors.Is(err, fs.ErrNotExist) {
		log.Fatal(err)
	}
	args := os.Args[1:]
	switch {
	case len(args) == 2 && args[0] == "add":
		todos = append(todos, Todo{Text: args[1]})
	case len(args) == 2 && args[0] == "done":
		number, err := strconv.Atoi(args[1])
		if err != nil {
			log.Fatal(err)
		}
		todos[number-1].Done = true
	case len(args) == 1 && args[0] == "list":
		for i, todo := range todos {
			mark := " "
			if todo.Done {
				mark = "x"
			}
			fmt.Printf("%d [%s] %s\n", i+1, mark, todo.Text)
		}
	default:
		log.Fatal("usage: todo add TEXT | done NUMBER | list")
	}
	data, err = json.Marshal(todos)
	if err != nil {
		log.Fatal(err)
	}
	if err := os.WriteFile("todos.json", data, 0o644); err != nil {
		log.Fatal(err)
	}
}
