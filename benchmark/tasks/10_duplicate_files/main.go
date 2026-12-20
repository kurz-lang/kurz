package main

import (
	"crypto/sha256"
	"fmt"
	"io/fs"
	"log"
	"os"
	"strings"
)

func main() {
	root := os.DirFS("files")
	groups := map[[32]byte][]string{}
	var order [][32]byte
	err := fs.WalkDir(root, ".", func(path string, entry fs.DirEntry, err error) error {
		if err != nil || entry.IsDir() {
			return err
		}
		data, err := fs.ReadFile(root, path)
		if err != nil {
			return err
		}
		hash := sha256.Sum256(data)
		if groups[hash] == nil {
			order = append(order, hash)
		}
		groups[hash] = append(groups[hash], path)
		return nil
	})
	if err != nil {
		log.Fatal(err)
	}
	for _, hash := range order {
		if len(groups[hash]) > 1 {
			fmt.Println(strings.Join(groups[hash], " "))
		}
	}
}
