const std = @import("std");

// To add a day: copy day01/ to dayNN/ and add "dayNN" here.
const days = [_][]const u8{
    "day01",
    "day02",
    "day03",
};

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const test_step = b.step("test", "Run tests for every day");

    for (days) |day| {
        const exe = b.addExecutable(.{
            .name = day,
            .root_module = b.createModule(.{
                .root_source_file = b.path(b.fmt("{s}/main.zig", .{day})),
                .target = target,
                .optimize = optimize,
            }),
        });
        b.installArtifact(exe);

        // `zig build dayNN` builds and runs it; args after `--` are passed through.
        const run_cmd = b.addRunArtifact(exe);
        run_cmd.setCwd(b.path("."));
        if (b.args) |args| run_cmd.addArgs(args);
        b.step(day, b.fmt("Run {s}", .{day})).dependOn(&run_cmd.step);

        const run_tests = b.addRunArtifact(b.addTest(.{ .root_module = exe.root_module }));
        test_step.dependOn(&run_tests.step);
    }
}
