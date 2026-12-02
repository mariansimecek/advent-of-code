package main

import "core:fmt"
import "core:slice"
import "core:strings"
import utf8 "core:unicode/utf8"


// PROGRAM :: "rrbbyy"
PROGRAM :: #load("input.txt")
SEQUENCE := "roygbv"

main :: proc() {
	program_runes := utf8.string_to_runes(string(PROGRAM))

	steps := count_total_steps(program_runes)
	reorder_program(program_runes)

	steps = count_total_steps(program_runes)
	fmt.printfln("Result: %d", steps)

}

count_total_steps :: proc(program: []rune) -> int {
	steps := 0
	current := 'r'
	for instruction in program {
		if instruction == '\n' {continue}
		count := step_count(current, instruction)
		steps += count
		current = instruction
	}

	return steps
}

reorder_program :: proc(input: []rune) {
	slice.sort_by(input, proc(a: rune, b: rune) -> bool {
		n := len(SEQUENCE)
		ka := (n - strings.index_rune(SEQUENCE, a)) % n
		kb := (n - strings.index_rune(SEQUENCE, b)) % n
		return ka < kb
	})
}


step_count :: proc(current, next: rune) -> int {
	if current == next {return len(SEQUENCE)}

	current_idx := strings.index_rune(SEQUENCE, current)
	next_idx := strings.index_rune(SEQUENCE, next)
	assert(current_idx != -1)
	assert(next_idx != -1)

	if current_idx < next_idx {return next_idx - current_idx} else {
		return (len(SEQUENCE) - current_idx) + next_idx
	}}
