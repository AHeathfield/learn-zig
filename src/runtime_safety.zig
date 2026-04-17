const std = @import("std");
const expect = std.testing.expect;

// Safety is on by default and helps detect illegal behaviour such as out of bound indices
// It's recommended to develop and test with safety on despite the speed penalities

// THIS ONE WILL FAIL TEST
// test "out of bounds" {
//     const a = [3]u8{ 1, 2, 3 };
//     var index: u8 = 5;
//     const b = a[index];
//
//     _ = b;
//     index = index;
// }

// THIS ONE WILL PASS TEST
test "out of bounds, no safety" {
    @setRuntimeSafety(false);
    const a = [3]u8{ 1, 2, 3 };
    var index: u8 = 5;
    const b = a[index];

    _ = b;
    index = index;
}

// =========== Unreachable ==========
// "unreachable" is an assertion to the compiler that this statement will not be reached
// Reaching an unreachable is detectable illegal behaviour
// It is the type "noreturn" and is compatible with all other types

// THIS TEST WILL CAUSE AN ERROR
// test "unreachable" {
//     const x: i32 = 1;
// const y: u32 = if (x == 2) 5 else unreachable;
// _ = y;
// }

// NOTE: This is good with switch cases!
