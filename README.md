# Rust Language Examples Collection

A collection of practical Rust programming examples demonstrating various core concepts and patterns.

## Projects Overview

This repository contains five Rust projects showcasing different aspects of the language:

1. **example1** - Struct definition and struct update syntax
2. **example2** - Basic arithmetic operations in Rust
3. **example3** - Interactive number guessing game with input handling
4. **example4** - Threads and structs demonstration
5. **version.rs** - Simple version information utility

## Project Details

### example1: Struct and Struct Update Syntax ([`src/main.rs`](./example1/src/main.rs))

This project demonstrates:
- Defining a `User` struct with multiple fields (`username`, `email`, `sign_in_count`, `active`)
- Creating instances using the `build_user()` function
- Using struct update syntax to create `user2` by copying and modifying fields from `user1`
- Accessing struct field values through dot notation

### example2: Basic Arithmetic Operations ([`main.rs`](./example2/main.rs))

This project covers Rust's arithmetic operators:
- Addition (`+`)
- Subtraction (`-`)
- Multiplication (`*`)
- Division (`/`)
- Remainder/modulo operator (`%`)

### example3: Number Guessing Game ([`main.rs`](./example3/main.rs))

A classic interactive application demonstrating:
- Random number generation using `rand` crate
- User input handling with `std::io`
- String parsing and error handling with `match`
- Loop-based game logic
- Win/loss conditions

### example4: Threads and Structs ([`main.rs`](./example4/main.rs))

This project shows concurrent programming with threads:
- Defining a `Hamster` struct
- Creating OS-level threads with `std::thread::spawn()`
- Running code in parallel
- Joining threads to wait for completion
- Printing from different thread contexts

### version.rs: Version Information ([[`version.rs`](./version.rs)])

A simple utility that prints the current version ("Version 1.0").

**Compilation:** `rustc version.rs`  
**Execution:** `./version` (requires executable bit set)

## Getting Started

### Prerequisites

- Rust installed ([`rustup`](https://rustup.rs/))
- Recommended: Cargo for package management

### Building Each Example

```bash
# For projects with src/ directory (example1)
cd example1/src
rustc main.rs  # or cargo build if using Cargo.toml

# For direct .rs files (examples 2, 3, 4, version.rs)
cd <project_directory>
rustc main.rs  # or the appropriate file

# Compile and run example3 (guesser game)
cd example3
rustc main.rs --extern rand=$(rustc --print sysroot)/lib/rustlib/x86_64/lib/librand-*.rlib 2>/dev/null || \
    rustc main.rs -L target/debug/deps --extern rand

# Compile and run example4 (threads)
cd example4
rustc main.rs --extern std=... # may need to handle external crates

```

> **Note:** Example3 depends on the `rand` crate. You'll need either:
> 1. A working Cargo setup with `Cargo.toml` defining dependencies, or
> 2. To compile examples using Cargo instead of rustc directly

### Running Compiled Binaries

```bash
# Make binaries executable (if not done automatically)
chmod +x example*/*

# Run compiled examples
./example3/main          # Start the guessing game
./version                # Check project version
# Other examples output their results...
```

## Key Concepts Demonstrated

- Struct definition and field access
- Struct update syntax (`..` operator)
- User input and console I/O
- Error handling with `match`
- Random number generation
- Basic concurrent programming with threads
- Arithmetic operations
- Type annotations and inference

## Project Structure

```
./
├── README.md
├── example1/          # Struct demonstration
│   └── src/
│       └── main.rs
├── example2/          # Arithmetic operations
│   └── src/
│       └── main.rs
├── example3/          # Guessing game
│   └── main.rs
├── example4/          # Threads and structs
│   └── main.rs
└── version.rs
```

## Contributing

Feel free to add new examples or improve existing ones! Each example should be self-contained and demonstrate a specific Rust concept clearly.

## License

This collection is provided as-is for educational purposes.

---
