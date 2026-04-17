const std = @import("std");
const expect = std.testing.expect;

// Like C/C++ structs
// No guarantees about the in-memory order of fields in a struct or its size
const Vec3 = struct {
    x: f32,
    y: f32,
    z: f32,
};

test "struct usage" {
    const my_vector: Vec3 = .{
        .x = 0,
        .y = 100,
        .z = 50,
    };
    _ = my_vector;
}

// NOTE: You must initialize all values unless there are default values defined in the struct

const Vec2 = struct {
    x: f32 = 0,
    y: f32 = 0,
};

test "struct defaults" {
    const my_vec: Vec2 = .{
        .x = 25,
    };
    _ = my_vec;
}

// They can also contain functions
// NOTE: Structs have the unique property that when given a pointer to a struct, one level of dereferencing is done automatically when accessing fields
const Stuff = struct {
    x: i32,
    y: i32,
    // NOTE: HERE, no need to deref self.x and self.y
    fn swap(self: *Stuff) void {
        const tmp = self.x;
        self.x = self.y;
        self.y = tmp;
    }
};

test "automatic dereference + struct method" {
    var thing = Stuff{
        .x = 10,
        .y = 20,
    };
    thing.swap();
    try expect(thing.x == 20);
    try expect(thing.y == 10);
}
