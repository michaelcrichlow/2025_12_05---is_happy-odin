package test

import "core:fmt"
import "core:math"
print :: fmt.println

main :: proc() {
    print(is_happy(19))

    happy_nums := [?]int{1, 7, 10, 13, 19, 23, 28, 31, 32, 44, 49, 68, 70, 79, 82, 86, 91, 97, 100}
    for val in happy_nums {
        assert(is_happy(val) == true)
    }

    unhappy_nums := [?]int{2, 3, 4, 5, 6, 8, 9, 11, 12, 14, 15, 16, 17, 18, 20, 21, 22, 24, 25, 26}
    for val in unhappy_nums {
        assert(is_happy(val) == false)
    }

    print("All asserts passed!")

    // OUTPUT:
    // true
    // All asserts passed!
}


is_happy :: proc(n: int) -> bool {
    _n := n
    count := 0

    for (_n != 1 && count < 20) {
        _n = get_sum_of_squares_of_digits(_n)
        count += 1
    }
    
    return _n == 1
}

get_sum_of_squares_of_digits :: proc(n: int) -> int {
    _n := n
    div, mod := 1_000, 0
    total := 0

    for (_n > 9) {
        div, mod = math.divmod(_n, 10)
        total += (mod * mod)
        _n = div
    }

    // Add last number
    total += (_n * _n)

    return total
}
