import cli.Monotonic

Solution(parsed) := { parse : Iter(Str) -> parsed, part_01 : parsed -> U64, part_02 : parsed -> U64 }.{
	run! = |self, lines| {
		time_start = Monotonic.now!()
		parsed = (self.parse)(lines)
		time_parsed = Monotonic.now!()

		result_01 = (self.part_01)(parsed)
		time_part_01 = Monotonic.now!()

		result_02 = (self.part_02)(parsed)
		time_part_02 = Monotonic.now!()

		{
			parse: time_parsed.since(time_start),
			part_01: {
				time: time_part_01.since(time_parsed),
				result: result_01,
			},
			part_02: {
				time: time_part_02.since(time_part_01),
				result: result_02,
			},
		}
	}
}
