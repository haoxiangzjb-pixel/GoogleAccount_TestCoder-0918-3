// Zig error handling using union enums

// Define a custom error set
const MyError = error{
    FileNotFound,
    PermissionDenied,
    InvalidInput,
    OutOfMemory,
};

// Define a union type that can hold either a success value or an error
const Result = union(enum) {
    success: i32,
    error: MyError,
};

// Function that demonstrates error handling with union enums
fn divide(a: i32, b: i32) Result {
    if (b == 0) {
        return Result{ .error = MyError.InvalidInput };
    }
    
    return Result{ .success = a / b };
}

// Another function that might fail
fn processData(input: ?i32) Result {
    if (input == null) {
        return Result{ .error = MyError.InvalidInput };
    }
    
    const value = input.?;
    if (value < 0) {
        return Result{ .error = MyError.InvalidInput };
    }
    
    return Result{ .success = value * 2 };
}

// Function to handle the result union
fn handleResult(result: Result) void {
    // Pattern matching on the union
    switch (result) {
        .success => |value| {
            std.debug.print("Success: {d}\n", .{value});
        },
        .error => |err| {
            std.debug.print("Error occurred: {any}\n", .{err});
        },
    }
}

const std = @import("std");

pub fn main() !void {
    std.debug.print("Zig Error Handling with Union Enums Demo\n", .{});
    std.debug.print("========================================\n", .{});
    
    // Test division function
    std.debug.print("\nTesting division function:\n", .{});
    
    var result1 = divide(10, 2);
    handleResult(result1);  // Should succeed: 5
    
    var result2 = divide(10, 0);
    handleResult(result2);  // Should fail: InvalidInput
    
    // Test process data function
    std.debug.print("\nTesting process data function:\n", .{});
    
    var result3 = processData(5);
    handleResult(result3);  // Should succeed: 10
    
    var result4 = processData(null);
    handleResult(result4);  // Should fail: InvalidInput
    
    var result5 = processData(-3);
    handleResult(result5);  // Should fail: InvalidInput
    
    // Demonstrate Zig's built-in error unions (T!T pattern)
    std.debug.print("\nUsing Zig's built-in error union syntax:\n", .{});
    
    // This function returns an error union: MyError!i32
    const builtin_result = tryOrError(10, 2);
    std.debug.print("Built-in error union result: {d}\n", .{builtin_result}) catch |err| {
        std.debug.print("Caught error: {any}\n", .{err});
    };
    
    _ = tryOrError(10, 0) catch |err| {
        std.debug.print("Caught error from built-in union: {any}\n", .{err});
    };
}

// Function that returns Zig's built-in error union type
fn tryOrError(a: i32, b: i32) MyError!i32 {
    if (b == 0) {
        return MyError.InvalidInput;
    }
    return a / b;
}