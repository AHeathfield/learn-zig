// Shows how to run tests in zig!
const std = @import("std");
const expect = std.testing.expect;

test "always succeeds" {
    try expect(true);
}
