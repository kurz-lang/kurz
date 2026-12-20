package main
import "fmt"
func main() {
	x := 9223372036854775807
	for i := range 2 { x += i }
	fmt.Println(x)
}
