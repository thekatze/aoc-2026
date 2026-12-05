app [main!] {
	cli: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst",
	roc: "0.1.0",
}

import cli.Stdout
import cli.Stderr
import cli.File
import cli.Path
import cli.OsStr
import cli.Utc

import Solution
import Day01 exposing [day_01]

days = [
	|lines| day_01.run!(lines),
]

run! = |args| {
	day_arg = args
		|> List.get(0)
		|> Try.map_err(|_| InvalidArguments)?
		|> OsStr.to_str_try
		|> Try.map_err(|_| InvalidArguments)?
		|> U64.from_str
		|> Try.map_err(|_| InvalidArguments)?

	file_arg = List.get(args, 1) ? |_| InvalidArguments

	lines = file_arg
		|> Path.from_os_str
		|> File.open_reader!
		|> Try.map_err(|e| FileReadFailed(file_arg, e))?
		|> File.Reader.lines
		|> Stream.map(
			|line| match line {
				Ok(str) => str
				Err(_) => crash "invalid utf-8"
			},
		)
		|> Stream.collect!

	run_day = days
		|> List.get(day_arg - 1)
		|> Try.map_err(|_| InvalidArguments)?

	result = run_day(lines |> List.iter)

	dbg result

	Ok({})
}

main! = |args| {
	match run!(args) {
		Ok(_) => Ok({})
		Err(InvalidArguments) => {
			_ = Stderr.line!("Error InvalidArguments:\n\tI expected two arguments.\n\tRun the app like this: `roc main.roc 1 inputs/day01.txt`")
			Err(Exit(1))
		}
		Err(FileReadFailed(file_path, file_err)) => {
			_ = Stderr.line!("Error FileReadFailed:\n\tI tried to read the file at path: `${file_path |> Str.inspect}`\n\tBut I got this error: `${file_err |> Str.inspect}`")
			Err(Exit(1))
		}
		Err(err) => Err(err)
	}
}
