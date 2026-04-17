const std = @import("std");
const expect = std.testing.expect;

// An error is like an enum, where each error in the set is a value
// There are no exceptions in Zig, errors are values

// Creating an error set
const FileOpenError = error{
    AccessDenied,
    OutOfMemory,
    FileNotFound,
};

// Note coercion means the compiler automatically converts one type to another when its safe to do so

// Error sets coerce to their supersets
const AllocationError = error{OutOfMemory};

test "coerce error from a subset to a superset" {
    const err: FileOpenError = AllocationError.OutOfMemory;
    try expect(err == FileOpenError.OutOfMemory);
}

test "error union" {
    // An error set type and another type can be combined with the ! op to form an error union type
    const maybe_error: AllocationError!u16 = 10;

    // Create a value of an error type
    // catch is used here, which is followed by an expression which is evaluated when the value preceding it is an error
    // It is used to provide a fallback value, it could also be another type such as noreturn
    const no_error = maybe_error catch 0;

    try expect(@TypeOf(no_error) == u16);
    try expect(no_error == 10);
}

// Functions often return error unions
// Here's one using a catch where the |err| receives the value of the error
// This is called payload capturing (not lambda)

fn failingFunc() error{Oops}!void {
    return error.Oops;
}

test "returning an error" {
    failingFunc() catch |err| {
        try expect(err == error.Oops);
        return;
    };
}

// "try x" is a shortcut for "x catch |err| return err" and is commonly used where handling an error isn't appropriate
// Zig's try and catch are unrelated to try-catch in other langs
fn failFn() error{Oops}!i32 {
    try failingFunc();
    return 12;
}

test "try" {
    const v = failFn() catch |err| {
        try expect(err == error.Oops);
        return;
    };
    try expect(v == 12); // is never reached
}

// errdefer works like defer but only exe func is returned from with an error inside of the errdefer's block
var problems: u32 = 98;

fn failFnCounter() error{Oops}!void {
    errdefer problems += 1;
    try failingFunc();
}

test "errdefer" {
    failFnCounter() catch |err| {
        try expect(err == error.Oops);
        try expect(problems == 99);
        return;
    };
}

// Error unions returned from a func can have their error sets inferred by not having an explicit error set
fn createFile() !void {
    return error.AccessDenied;
}

test "inferred error set" {
    //type coercion successfully takes place
    const x: error{AccessDenied}!void = createFile();

    // Zig does not let us ignore unions via _ = x;
    // we must unwrap it with "try", "catch", or "if" by any means
    _ = x catch {};
}

// Error sets can be merged
const A = error{ NotDir, PathNotFound };
const B = error{ OutOfMemory, PathNotFound };
const C = A || B;

// "anyerror" is the global error set
// due to being the superset of all error sets, can have an error from any set coerced to it
// try to avoid anyerror
