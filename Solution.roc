import cli.Utc

Solution(parsed) := { parse : Iter(Str) -> parsed, part_01 : parsed -> U64, part_02 : parsed -> U64 }.{
	run! = |self, lines| {
		time_start = Utc.now!()
		parsed = (self.parse)(lines)
		time_parsed = Utc.now!()

		result_01 = (self.part_01)(parsed)
		time_part_01 = Utc.now!()

		result_02 = (self.part_02)(parsed)
		time_part_02 = Utc.now!()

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
