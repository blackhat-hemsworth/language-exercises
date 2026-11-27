const std = @import("std");

fn iMax(slice: []const u8) struct { usize, u8 } {
    var max: u8 = 0;
    var i: usize = 0;
    for (slice, 0..) |item, idx| {
        if (item > max) {
            max = item;
            i = idx;
        }
    }

    return .{ i, max };
}
fn solveLine(nums: []const u8, comptime digits: u8) !u64 {
    var return_num: [digits]u8 = undefined;

    var start: usize = 0;
    var numbase: []const u8 = nums[0..];
    var numslice: []const u8 = undefined;
    for (0..digits) |i| {
        numbase = numbase[start..];
        numslice = numbase[0..(numbase.len - (digits - i) + 1)];
        start, return_num[i] = iMax(numslice);

        // std.debug.print("{any}\n{any} --> ({d}, @{d})\n", .{ numbase, numslice, return_num[i], start });
        start += 1;
        return_num[i] += '0';
    }

    return try std.fmt.parseInt(u64, &return_num, 10);
}

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();
    const io = init.io;

    const args = try init.minimal.args.toSlice(arena);
    const path = if (args.len > 1) args[1] else "day03/input.txt";

    // Read the whole file into memory.
    const contents = try std.Io.Dir.cwd().readFileAlloc(io, path, arena, .unlimited);

    // Stdout is buffered: writes collect in `buf` and go out on flush().
    var buf: [4096]u8 = undefined;
    var file_writer: std.Io.File.Writer = .init(.stdout(), io, &buf);
    const out = &file_writer.interface;

    var gpa: std.heap.DebugAllocator(.{}) = .init;
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var total: usize = 0;
    var lines = std.mem.splitScalar(u8, std.mem.trimEnd(u8, contents, "\n"), '\n');
    while (lines.next()) |line| {
        const nums = try allocator.alloc(u8, line.len);
        for (line, 0..) |char, i| {
            nums[i] = char - '0'; // this is so fun
        }

        const n = try solveLine(nums, 12);
        // try out.print("{s}-> {d}\n", .{ line, n });
        total += n;
        allocator.free(nums);
    }

    try out.print("total: {d}\n", .{total});
    try out.flush();
}

test "solveLine counts words" {
    // try std.testing.expectEqual(@as(usize, 3), solveLine("advent of code"));
    // try std.testing.expectEqual(@as(usize, 0), solveLine(""));
}
