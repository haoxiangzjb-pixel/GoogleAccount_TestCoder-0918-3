# Zig Point Structure

This project contains a Zig implementation of a Point structure and code to save point data to a file with a random name.

## Files

- `point.zig` - Main Zig file containing:
  - Definition of the `Point` struct with `x` and `y` coordinates
  - Implementation to save point data to a file with random name

## How to run

If Zig is installed on your system, you can compile and run the program using:

```bash
zig run point.zig
```

This will create a file with a random name containing the point data.

## Structure Definition

The `Point` struct contains:
- `x`: f32 coordinate
- `y`: f32 coordinate