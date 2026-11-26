// SPDX-License-Identifier: Apache-2.0

//! Runtime configuration, built once from the command line.
//!
//! Tiger Style separates compile-time capacity from runtime choice: capacities
//! live in `constants.zig` and are fixed at compile time, while the values a
//! user may select (worker count, output format, memory ceiling) live here.
//! Nineteen modules never read the command line directly; they receive a
//! `*const Config`, so behaviour is a function of one immutable value.
const std = @import("std");
const assert = std.debug.assert;
const constants = @import("constants.zig");

pub const Format = enum { text, json, json_plus, sarif, junit };

/// Which output ordering the run uses.
pub const Ordering = enum { source, reverse_source, name, sequence };

pub const Config = struct {
    /// Worker threads to run. 1 means the single-threaded fast path.
    worker_count: u32 = 1,
    /// Bytes of arena the engine may reserve at startup.
    memory_bytes_max: usize = 24_000 << 20,
    /// Print progress and per-worker summaries.
    verbose: u32 = 0,
    /// Suppress the summary line entirely.
    quiet: bool = false,
    /// Machine-readable output selection.
    format: Format = .text,
    /// Result ordering.
    ordering: Ordering = .source,
    /// Stream input in this many lines at a time; 0 disables streaming.
    stream_lines: usize = 0,
    /// Look-ahead margin for streaming.
    stream_margin: usize = 0,
    /// Run a single worker task without threading, for reproducible tracing.
    solo: bool = false,
    /// Seed for the random generator, or null to seed from the clock.
    seed: ?u64 = null,

    /// Validates the runtime knobs. Called once, immediately after parsing.
    pub fn validate(config: *const Config) !void {
        assert(@sizeOf(Config) <= 256);
        if (config.worker_count == 0) return error.WorkerCountZero;
        if (config.worker_count > constants.core_count_max) return error.WorkerCountTooLarge;
        if (config.stream_lines > 0 and config.worker_count > 1) //
            return error.StreamingNeedsOneWorker;
        if (config.memory_bytes_max < 1 << 20) return error.MemoryTooSmall;
    }
};

test "config rejects a zero and an excessive worker count" {
    var config: Config = .{};
    try config.validate();
    try std.testing.expectEqual(@as(u32, 1), config.worker_count);

    config.worker_count = 0;
    try std.testing.expectError(error.WorkerCountZero, config.validate());

    config.worker_count = constants.core_count_max + 1;
    try std.testing.expectError(error.WorkerCountTooLarge, config.validate());
}

test "config rejects streaming with more than one worker" {
    var config: Config = .{ .stream_lines = 1024 };
    try config.validate();
    config.worker_count = 2;
    try std.testing.expectError(error.StreamingNeedsOneWorker, config.validate());
}

test "config rejects an unusably small memory ceiling" {
    var config: Config = .{ .memory_bytes_max = 1024 };
    try std.testing.expectError(error.MemoryTooSmall, config.validate());
}
