const std = @import("std");
const expect = std.testing.expect;

// ============== Pointers ==================
// Cannot be 0 or null value
// "*T", where "T" is the child type
// Referencing is done with "&variable"
// Deref is done with "variable.*"
fn increment(num: *u8) void {
    num.* += 1;
}

test "pointers" {
    var x: u8 = 1;
    increment(&x);
    try expect(x == 2);
}

// THIS WILL NOT PASS
// test "naughty pointer" {
//     var x: u16 = 5;
//     x -= 5;
//     var y: *u8 = @ptrFromInt(x);
//     y = y;
// }

// const pointers cannot be used to modify the referenced data
// Ref a const var yields a const pointer

// THIS WILL NOT PASS
// test "const pointers" {
//     const x: u8 = 1;
//     var y = &x;
//     y.* += 1;
//     y = y;
// }

// usize and isize are given as unsigned and signed integers which are the same size as pointers
test "usize" {
    try expect(@sizeOf(usize) == @sizeOf(*u8));
    try expect(@sizeOf(isize) == @sizeOf(*u8));
}

// ================ Many-item Pointers =============
// For buffers (array) which don't have compile-time known lengths (ex. std::vector in cpp)
// syntax: [*]T instead of *T
// See this more detail https://zig.guide/language-basics/many-item-pointers
fn doubleAllManypointer(buffer: [*]u8, byte_count: usize) void {
    var i: usize = 0;
    while (i < byte_count) : (i += 1) {
        buffer[i] *= 2;
    }
}

test "many-item pointers" {
    var buffer: [100]u8 = [_]u8{1} ** 100;
    const buffer_ptr: *[100]u8 = &buffer;

    const buffer_many_ptr: [*]u8 = buffer_ptr;
    doubleAllManypointer(buffer_many_ptr, buffer.len);
    for (buffer) |byte| try expect(byte == 2);

    const first_elem_ptr: *u8 = &buffer_many_ptr[0];
    const first_elem_ptr_2: *u8 = @ptrCast(buffer_many_ptr);
    try expect(first_elem_ptr == first_elem_ptr_2);
}

// ============== Slices ==============
// Thought of many-item pointers ([*]T) with a length (usize).
// Use the syntax "[]T" (like in parameters)
// Easier to use safely and more conveinent than many-item pointers as they store the valid length of the buffer with them
// AKA "fat pointers" since they are typically double the size of a normal pointer
// NOTE: They are the most common way to pass around buffers in Zig

// for loops work on slices!!!!
// "x[n..m]" is used to create a slice from an array (slicing operation)
// This creates a slice which is a view into the array consisting of a pointer and length
// NOTE: Slicing includes first element (n) but not last element (m)
fn total(values: []const u8) usize {
    var sum: usize = 0;
    for (values) |v| sum += v;
    return sum;
}

test "slices" {
    const array = [_]u8{ 1, 2, 3, 4, 5 };
    const slice = array[0..3];
    try expect(total(slice) == 6);
}

// x[n..] can be used when you want to slice to the end
test "slices 2" {
    var array = [_]u8{ 1, 2, 3, 4, 5 };
    const slice = array[0..];
    _ = slice;
}
