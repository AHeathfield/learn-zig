# Learn Zig Example Codes
These are just some zig programs I wrote to help me learn the basics of zig language.

## Starting new project
Whenever starting a new zig project create the project folder then inside it run:
```bash
zig init
```
- From here I usually just delete the main.zig and root.zig in the src/ folder and work on my own

## How to run a program
```bash
zig run src/<file name>
```

## How to run a test file
If a file contains a test it will run all tests in it. If it has 0 tests it will just say 0 tests passed.
```bash
zig test src/<file name>
```

## How to build
Setup the build.zig file (figure it out lol).
- This just builds the project based on the build.zig
```bash
zig build
```
- This builds but also shows a summary
```bash
zig build --summary all
```


### Some useful things
- ```_``` is a discard or ignored value placeholder. Every value in zig must be used or it won't compile, this basically just says I know this exist but I intentionally don't want to use it
- Built-in functions have an @ before them, ex: ```@import()```
- The zig fmt runs by default and will make enums for example all on one line
    - To fix this just add a comma on the last element
    ```zig
    const Value = enum {
        zero,
        one,
        two, // <-- Here!
    };
    ```
