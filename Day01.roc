import Solution

Day01 :: {}.{
	day_01 : Solution
	day_01 = {
		parse: |lines| {
			lines
				|> Iter.map(|line| U64.from_str(line).ok_or(0))
				|> Iter.fold(
					Dict.empty(),
					|acc, number| match acc.get(number) {
						Ok(count) => acc.insert(number, count + 1.U64)
						Err(_) => acc.insert(number, 1.U64)
					},
				)
				|> Dict.to_list
				|> List.sort_by_reversed(|item| item.1)
		},
		part_01: |input| {
			input
				|> List.split_at(3)
				|> (|split| split.before)
				|> List.fold(1, |acc, item| acc * item.0)
		},
		part_02: |input| {
			input
				|> List.split_at(input.len() - 3)
				|> (|split| split.others)
				|> List.fold(1, |acc, item| acc * item.0)
		},
	}
}

test_input =
	\\57
	\\57
	\\55
	\\57
	\\76
	\\78
	\\57
	\\45
	\\43
	\\78
	\\43
	\\76
	\\43
	\\78
	\\57
	\\45
	\\57
	\\76
	\\43
	\\43
	\\76
		|> Str.split_on("\n")
		|> List.iter

expect (test_input |> Day01.day_01.parse |> Day01.day_01.part_01) == 186276
expect (test_input |> Day01.day_01.parse |> Day01.day_01.part_02) == 193050
