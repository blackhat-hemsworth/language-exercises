const std = @import("std");

fn solveLine(line: []const u8, dial: i32) !struct { usize, i32 } {
    const dist: i32 = try std.fmt.parseInt(i32, line[1..], 10);
    const diff: i32 = if (line[0] == 'R') dist else -1 * dist;
    const new_dial: i32 = @mod(dial + diff, 100);

    const count: usize = if (new_dial == 0) 1 else 0;
    return .{ count, new_dial };
}

fn solveLine2(line: []const u8, dial: i32) !struct { usize, i32 } {
    const dist: i32 = try std.fmt.parseInt(i32, line[1..], 10);
    const diff: i32 = if (line[0] == 'R') dist else -1 * dist;
    const new_dial: i32 = @mod(dial + diff, 100);

    const count: usize = if (dial + diff <= 0 and dial != 0) 1 + @abs(@divTrunc(dial + diff, 100)) else 0 + @abs(@divTrunc(dial + diff, 100));
    return .{ count, new_dial };
}

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();
    const io = init.io;

    const args = try init.minimal.args.toSlice(arena);
    const path = if (args.len > 1) args[1] else "day01/input.txt";

    // Read the whole file into memory.
    const contents = try std.Io.Dir.cwd().readFileAlloc(io, path, arena, .unlimited);

    // Stdout is buffered: writes collect in `buf` and go out on flush().
    var buf: [4096]u8 = undefined;
    var file_writer: std.Io.File.Writer = .init(.stdout(), io, &buf);
    const out = &file_writer.interface;

    // Split on '\n' to do something for each line. Trim the final newline first
    // so there's no empty "line" at the end. Blank lines in the middle are kept.
    var total: usize = 0;
    var dial: i32 = 50;
    var lines = std.mem.splitScalar(u8, std.mem.trimEnd(u8, contents, "\n"), '\n');
    while (lines.next()) |line| {
        const n, dial = try solveLine2(line, dial);
        try out.print("+{d} ticks: \"{s}\", dial at {d}\n", .{ n, line, dial });
        total += n;
    }

    try out.print("total: {d}\n", .{total});
    try out.flush();
}

test "solveLine counts words" {
    try std.testing.expectEqual(@as(usize, 3), solveLine("advent of code"));
    try std.testing.expectEqual(@as(usize, 0), solveLine(""));
}
