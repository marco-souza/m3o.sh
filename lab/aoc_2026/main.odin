package main

import "core:strconv"
import "core:fmt"
import "core:os"
import "aoc"

main :: proc() {
  day := 0
  if len(os.args) > 1 {
    fmt.printfln("args=%v", os.args)
    day_str := os.args[1]
    day_int, ok := strconv.parse_int(day_str)
    if !ok {
      fmt.printfln("failed to parse day")
      return
    }

    fmt.printfln("parsed day=%d", day_int)

    day = day_int
  }

  fmt.printfln("%d", day)

  switch day {
  case 1:
    input := aoc.parse_input(aoc.DAY_1_INPUT)
    most, least := aoc.day_1(input)
    fmt.println(most, least)

  case:
    fmt.printfln("invalid day=%d", day)
  }
}
