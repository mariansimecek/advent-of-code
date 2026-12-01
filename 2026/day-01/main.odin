package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

Stat :: struct {
	id:    string,
	count: int,
}

PART_TWO :: true

main :: proc() {
	fmt.println("Hello word")

	bytes, read_err := os.read_entire_file("input.txt", context.allocator)
	if read_err != nil {
		fmt.printfln("Failed to read file: %w", read_err)
		return
	}

	data := string(bytes)

	lines, split_err := strings.split(data, "\n")
	if split_err != nil {
		fmt.printfln("Failed to split lines: %w", split_err)
		return
	}


	stats := make([dynamic]Stat)

	for line, index in lines {
		line := strings.trim_space(line)
		if len(line) == 0 {continue}

		item := get_item(stats, line)
		if item != nil {
			item.count += 1
		} else {
			append(&stats, Stat{id = line, count = 1})
		}

		fmt.printfln("#%d: %s", index, line)
	}


	slice.sort_by(stats[:], proc(a, b: Stat) -> bool {
		if a.count != b.count {
			return a.count > b.count
		}
		return a.id < b.id
	})

	if PART_TWO {
		slice.reverse(stats[:])
	}

	sum := 1
	for item in stats[:3] {
		id_as_num, ok := strconv.parse_int(item.id)
		if !ok {
			fmt.printfln("Fail parse to number (%s)", item.id)
			return
		}
		sum *= id_as_num
	}

	fmt.printfln("Result: %d", sum)
}


get_item :: proc(stats: [dynamic]Stat, id: string) -> ^Stat {
	for &stat in stats {
		if stat.id == id {
			return &stat
		}
	}
	return nil
}
