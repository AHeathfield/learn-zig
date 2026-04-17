const std = @import("std");

// Going based off this tutorial https://ziglang.org/learn/build-system/
pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    const exe = b.addExecutable(.{
        .name = "hello",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/hello_world.zig"),
            .target = b.graph.host,
            .optimize = optimize,
        }),
    });

    b.installArtifact(exe);

    // This is so we can run "zig build run --summary all"
    const run_exe = b.addRunArtifact(exe);

    const run_step = b.step("run", "Run the application");
    run_step.dependOn(&run_exe.step);
}
