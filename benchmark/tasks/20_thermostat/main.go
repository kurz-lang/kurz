package main

import "fmt"

func main() {
	readings := []float64{18, 18.5, 19.5, 21, 22.5, 22, 21, 19, 18, 17}
	heating := false
	for i := range readings {
		recent := readings[max(0, i-2) : i+1]
		total := 0.0
		for _, reading := range recent {
			total += reading
		}
		average := total / float64(len(recent))
		if average < 19 {
			heating = true
		}
		if average > 21 {
			heating = false
		}
		state := "off"
		if heating {
			state = "on"
		}
		fmt.Printf("%.2f %s\n", average, state)
	}
}
