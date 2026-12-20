package main
import "fmt"
func main() {
	items := []int{1, 2, 3}
	for i := range 4 { fmt.Println(items[i]) }
}
