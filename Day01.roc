import Solution

Day01 :: {}.{
	day_01 : Solution
	day_01 = {
		parse: |lines| lines,
		part_01: |_input| 0,
		part_02: |_input| 0,
	}
}

test_input = \\
		|> Str.split_on("\n")
		|> List.iter

expect ((Day01.day_01.parse)(test_input) |> Day01.day_01.part_01) == 0
expect ((Day01.day_01.parse)(test_input) |> Day01.day_01.part_02) == 0
