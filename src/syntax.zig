const std = @import("std");
const expect = std.testing.expect;

// NOTE: All values must be used or else error!!
pub fn main() void {
    // =========== Constants and Variables =========
    // Type is not needed if the data type can be inferred
    const constant: i32 = 5; // signed 32-bit constant
    var variable: u32 = 5000; // unsigned 32-bit var
    variable += 1;
    std.debug.print("Constant = {}, variable = {}\n", .{ constant, variable });

    // @as performs an explicit type coercion (converts to that type)
    const inferred_constant = @as(i32, 5);
    var inferred_variable = @as(u32, 5000);
    inferred_variable -= 1;
    std.debug.print("Inferreds: {}, {}\n", .{ inferred_constant, inferred_variable });

    // If no known value use undefined which is any type
    const a: i32 = undefined;
    // var b: i32 = undefined;
    std.debug.print("Printing undefined: {}\n", .{a});

    // =========== Arrays ===========
    // arrays are denoted [N]T, where N is # of elements and T is type
    // "_" is used to infer the size of array
    const arr_a = [5]u8{ 'h', 'e', 'l', 'l', 'o' };
    const arr_b = [_]u8{ 'h', 'e', 'l', 'l', 'o' };
    const length = arr_b.len; // 5
    std.debug.print("Legnth of arr_b = {}\n", .{length});

    // =========== If Else Statements ===========
    var x: u8 = 0;
    if (x == 0) {
        std.debug.print("Incrementing x by 1.\n", .{});
        x += 1;
    }

    if (x == 0) {
        std.debug.print("Should not print.\n", .{});
    } else {
        std.debug.print("X = {}, arr_a = {s}\n", .{ x, arr_a });
    }

    // Can use statements as expressions to
    x += if (true) 1 else 2;
    std.debug.print("X new val = {}\n", .{x});

    // ============= LOOPS ==============
    // While Loops
    var sum: u16 = 0;
    var i: u8 = 0;
    while (i < 100) {
        i += 1;
        sum += i;
    }
    // or I could do
    // while (i < 100) : (i += 1)
    // which has the benefit of if i call continue that will always run!

    // For Loops
    const string = [3]u8{ 'a', 'b', 'c' };
    for (string, 0..) |character, index| {
        std.debug.print("Char = {c}, Index = {}\n", .{ character, index });
    }

    // You have to use for loop vars in zig or else it errors, so you can just do this
    for (string) |character| {
        _ = character;
    }

    // you don't have to use the _ var
    for (string) |_| {}

    // =============== Defer ==============
    // Used to exe a statement after exiting the current block
    var num: i16 = 5;
    {
        defer num += 2;
        std.debug.print("Defer num before exiting block = {}\n", .{num});
    }
    std.debug.print("Defer num after exiting block = {}\n", .{num});

    // if there are multiple defers in a single block, they are exe in reverse order
}

// ============= SWITCH ================
// NOTE: Cases cannot fall through to other branches
test "switch statement" {
    var x: i8 = 10;
    switch (x) {
        -1...1 => {
            x = -x;
        },
        10, 100 => {
            // special considerations must be made
            // when dividing signed integers
            x = @divExact(x, 10);
        },
        else => {},
    }

    try expect(x == 1);
}

// Switch can also be expressions
test "switch expression" {
    var x: i8 = 10;
    x = switch (x) {
        -1...1 => -x,
        10, 100 => @divExact(x, 10),
        else => x,
    };
    try expect(x == 1);
}

// ============== Enums ================
const Direction = enum { north, south, east, west };

// May have a specified (integer) tag types
const Value = enum(u2) { zero, one, two };

// Enum's ordinal values start at 0 and can be accessed with the built-in func @intFromEnum
test "enum ordinal value" {
    try expect(@intFromEnum(Value.zero) == 0);
    try expect(@intFromEnum(Value.one) == 1);
    try expect(@intFromEnum(Value.two) == 2);
}

// Values can be overriden
const Value2 = enum(u32) {
    hundred = 100,
    thousand = 1000,
    million = 1000000,
    next,
};

test "set enum ordinal value" {
    try expect(@intFromEnum(Value2.hundred) == 100);
    try expect(@intFromEnum(Value2.thousand) == 1000);
    try expect(@intFromEnum(Value2.million) == 1000000);
    try expect(@intFromEnum(Value2.next) == 1000001);
}

// Enums can be given methods. These act as namespaced functions that can be called with the dot syntax.
const Suit = enum {
    clubs,
    spades,
    diamonds,
    hearts,
    pub fn isClubs(self: Suit) bool {
        return self == Suit.clubs;
    }
};

test "enum method" {
    try expect(Suit.spades.isClubs() == Suit.isClubs(.spades));
}

// Enums can also have var and const, but they act as namespaced globals and their values are unrelated and unattached to instances of the enum type.
const Mode = enum {
    var count: u32 = 0;
    on,
    off,
};

test "var and const enum declarations" {
    Mode.count += 1;
    try expect(Mode.count == 1);
}
