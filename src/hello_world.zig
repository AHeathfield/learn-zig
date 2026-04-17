const std = @import("std");

// !void means returns error or nothing
// I could also use void but its whatever lol
pub fn main() !void {
    std.debug.print("Hello, {s}!\n", .{"World"});
}
