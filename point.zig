const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Generate a random filename
    var buf: [16]u8 = undefined;
    std.crypto.random.bytes(&buf);
    var filename: [20]u8 = undefined;
    const len = try std.fmt.bufPrint(&filename, "point_{}.dat", .{std.fmt.fmtSliceHexLower(buf[0..8])});
    
    const file = try std.fs.cwd().createFile(filename[0..len], .{});
    defer file.close();
    
    // Write the point data to the file
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Point saved to file: {s}\n", .{filename[0..len]});
}