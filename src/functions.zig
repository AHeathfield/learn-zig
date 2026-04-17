// All function arguments are immutable - if a copy is desired the user must explicitly make one. Unlike variables, which are snake_case, functions are camelCase.

// Private by default (only usable in file)
fn privAddFive(x: u32) u32 {
    return x + 5;
}

// Public
pub fn addFive(x: u32) u32 {
    return privAddFive(x);
}

// Recursion
pub fn fibonacci(n: u16) u16 {
    if (n == 0 or n == 1) return n;
    return fibonacci(n - 1) + fibonacci(n - 2);
}

// ========= Comptime ==========
// Basically if I don't know the return type until it's "computated" then I could do this
pub fn comptimeAddFive(x: usize) usize {
    return x + 5;
}

// The usize in parameter is really useful for recursion (same with return param)
