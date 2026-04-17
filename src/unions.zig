const std = @import("std");
const expect = std.testing.expect;

// Allow you to define types that store ONE value of many possible typed fields
// WARNING: ONLY 1 field may be active at 1 time

// Bare union types do not have a guaranteed memory layout
const Result = union {
    int: i64,
    float: f64,
    bool: bool,
};

test "simple union" {
    var result = Result{ .int = 1234 };
    // THIS CAUSES AN ERROR
    // result.float = 12.34;
    result.int = 123;
}

// Can use enums to tag unions to detect which field is active
const Tag = enum { a, b, c };
const Tagged = union(Tag) {
    a: u8,
    b: f32,
    c: bool,
};

test "switch on tagged union" {
    var value = Tagged{ .b = 1.5 };
    switch (value) {
        // |*value| syntax allows us to capture a pointer to the values instead of the values themselves
        // Allowing us to use dereferencing to mutate the original value
        .a => |*byte| byte.* += 1,
        .b => |*float| float.* *= 2,
        .c => |*b| b.* = !b.*,
    }
    try expect(value.b == 3);
}

// Tag type of a tagged union can be inferred (below works)
// const Tagged = union(enum) { a: u8, b: f32, c: bool };

// "void" member types can have their type omitted from the syntax
const Tagged2 = union(enum) {
    a: u8,
    b: f32,
    c: bool,
    none, // type void
};
