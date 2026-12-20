package main

import (
	"fmt"
	"io"
	"net/http"
	"os"
	"sync"
)

func describe(url string) string {
	response, err := http.Get(url)
	if err != nil {
		return "failed"
	}
	defer response.Body.Close()
	body, err := io.ReadAll(response.Body)
	if err != nil {
		return "failed"
	}
	return fmt.Sprintf("%s %d %d", url, response.StatusCode, len(body))
}

func main() {
	urls := os.Args[1:]
	lines := make([]string, len(urls))
	var wg sync.WaitGroup
	for i, url := range urls {
		wg.Go(func() { lines[i] = describe(url) })
	}
	wg.Wait()
	for _, line := range lines {
		fmt.Println(line)
	}
}
