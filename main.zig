const builtin = @import("builtin");
const sdl3 = @import("sdl3");
const std = @import("std");

const ArenaAllocator = std.heap.ArenaAllocator;

const fps = 60;
const screen_width = 640;
const screen_height = 480;

pub fn main() !void {
    const parent_allocator: std.mem.Allocator = allocator: switch (builtin.mode) {
        .Debug => {
            var debug_allocator = std.heap.DebugAllocator(.{}).init;
            break :allocator debug_allocator.allocator();
        },
        else => break :allocator std.heap.page_allocator,
    };

    var arena = ArenaAllocator.init(parent_allocator);
    defer arena.deinit();

    defer sdl3.shutdown();

    // Initialize SDL with needed subsystems
    const init_flags = sdl3.InitFlags{ .video = true };
    try sdl3.init(init_flags);
    defer sdl3.quit(init_flags);

    // Initial window setup
    const window = try sdl3.video.Window.init("Byproducts", screen_width, screen_height, sdl3.video.Window.Flags{});
    defer window.deinit();
}
