const std = @import("std");

fn sliceRepeats(str: []const u8, window: usize) bool {
    var slider = std.mem.window(u8, str, window, window);
    const pattern = slider.next().?;
    while (slider.next()) |slide| {
        if (!std.mem.eql(u8, slide, pattern)) {
            return false;
        }
    }

    return true;
}

fn solveInt(int: u64) u64 {
    var buf: [20]u8 = undefined;
    const str = std.fmt.bufPrint(&buf, "{}", .{int}) catch "";

    // const pattern_divs = [_]usize{2};
    for (2..str.len + 1) |d| {
        if (@rem(str.len, d) == 0) {
            if (sliceRepeats(str, @divTrunc(str.len, d))) {
                return int;
            }
        }
    }

    return 0;
}

fn solveRange(low: u64, high: u64) u64 {
    var acc: u64 = 0;
    for (low..(high + 1)) |i| {
        acc += solveInt(i);
    }
    return acc;
}

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();
    const io = init.io;

    const args = try init.minimal.args.toSlice(arena);
    const path = if (args.len > 1) args[1] else "day02/input.txt";

    // Read the whole file into memory.
    const contents = try std.Io.Dir.cwd().readFileAlloc(io, path, arena, .unlimited);

    // Stdout is buffered: writes collect in `buf` and go out on flush().
    var buf: [4096]u8 = undefined;
    var file_writer: std.Io.File.Writer = .init(.stdout(), io, &buf);
    const out = &file_writer.interface;

    // Split on '\n' to do something for each line. Trim the final newline first
    // so there's no empty "line" at the end. Blank lines in the middle are kept.
    var total: usize = 0;
    var ranges = std.mem.splitScalar(u8, std.mem.trimEnd(u8, contents, "\n"), ',');
    while (ranges.next()) |range| {
        var ends = std.mem.splitScalar(u8, range, '-');
        const low = try std.fmt.parseInt(u64, ends.next().?, 10);
        const high = try std.fmt.parseInt(u64, ends.next().?, 10);
        const n = solveRange(low, high);
        try out.print("{s} --> {d}\n", .{ range, n });
        total += n;
    }

    try out.print("total: {d}\n", .{total});
    try out.flush();
}

test "solveLine counts words" {
    // try std.testing.expectEqual(@as(usize, 3), solveLine("advent of code"));
    // try std.testing.expectEqual(@as(usize, 0), solveLine(""));
}
