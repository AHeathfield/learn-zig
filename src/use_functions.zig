const std = @import("std");

// This is going to show how to call functions from another zig file
// Paths are relative, more info on them can be set in the build.zig
const functions = @import("functions.zig");

pub fn main() void {
    std.debug.print("Printing result from func: {}\n", .{functions.addFive(5)});
    std.debug.print("Printing type from comptime func: {}, result: {}\n", .{ @TypeOf(functions.comptimeAddFive(0)), functions.comptimeAddFive(0) });

    std.debug.print("Printing fibonnaci 7: {}\n", .{functions.fibonacci(7)});
}
