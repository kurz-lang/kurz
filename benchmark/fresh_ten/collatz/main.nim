proc main() =
    var best = 0
    var bestStart = 0
    for start in 1 .. 500000:
        var n = start
        var steps = 1
        while n != 1:
            if n mod 2 == 0:
                n = n div 2
            else:
                n = 3 * n + 1
            inc steps
        if steps > best:
            best = steps
            bestStart = start
    echo bestStart, " has ", best, " steps"

main()
