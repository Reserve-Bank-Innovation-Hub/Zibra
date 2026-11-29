// SPDX-License-Identifier: Apache-2.0

//! Module root for `zibra-qsort`: the `parallel_sort` rule example.
//!
//! `reference/upstream/rules/version5/parallel_sort/qsort.c` (64 lines) is a
//! Cobra *rule example*, not a Cobra program: it has no `cobra_main`, never
//! reads a byte of input, and its `main` ignores `argv`. It is a quicksort
//! workout Cobra ships beside the version5 parallel-sort rules so the engine's
//! own sort has a C one to be compared against, and everything it observes is
//! fixed at compile time: an array of 100 down to 1, the last-element pivot,
//! and the swap trace printed before every swap.
//!
//! So the faithful port is (a) a Zig program that reproduces the C's observable
//! behaviour, not (b) a program that drives the engine: there is no source
//! file, no token list and no rule for the engine to be handed. What the
//! program must reproduce byte for byte is stdout — one `%c %d<TAB>%d` line per
//! swap, `A 100<TAB>1` first and `A 51<TAB>50` last, then `Sorted array in
//! ascending order: \n`, the 100 values as `%d  ` and a newline — no stderr and
//! status 0. `printf` is the C library's, as in `src/apps/stmnt_per_line.zig`,
//! so the bytes are the C's own formatting.
//!
//! The one structural change is the recursion. `quickSort` in the C is
//! two-way recursion whose depth is bounded by the 100-element array (this
//! input reaches 99); the port keeps the suspended ranges in one fixed array of
//! 128 frames and pops them in the C's order — left range before right — so the
//! trace is identical and the stack is a stated bound rather than the process
//! stack. Exhaustion is a panic naming the capacity; it is unreachable here,
//! because the live ranges on the stack are disjoint and non-empty.

const std = @import("std");
const assert = std.debug.assert;

/// `int data[100]`: the array's length, fixed by the C.
const elements: usize = 100;
/// Suspended `quickSort` ranges. Live ranges are disjoint and each holds at
/// least one of the 100 elements, so at most 100 can be live; the C's recursion
/// is 99 frames deep on this input.
const stack_frames: usize = 128;

comptime {
    assert(stack_frames > elements);
    assert(elements > 1);
}

extern fn printf(format: [*c]const u8, ...) c_int;

/// `quickSort(data, 0, n - 1)` then the report; the C returns 0.
pub fn main() u8 {
    var data: [elements]c_int = undefined;
    for (&data, 0..) |*slot, index| {
        // `data[i] = 100 - i`, the C's descending input, in array order.
        slot.* = @intCast(elements - index);
    }
    assert(data[0] == elements);
    assert(data[elements - 1] == 1);
    quick_sort(&data);
    _ = printf("Sorted array in ascending order: \n");
    print_array(&data);
    return 0;
}

/// The C's `swap`: print both cells, then exchange them.
fn swap(tag: u8, first: *c_int, second: *c_int) void {
    assert(tag == 'I' or tag == 'A');
    const before_first = first.*;
    const before_second = second.*;
    _ = printf("%c %d\t%d\n", @as(c_int, @intCast(tag)), before_first, before_second);
    first.* = before_second;
    second.* = before_first;
    // The swap is the trace's promise: the two values really did change place.
    assert(first.* == before_second and second.* == before_first);
}

/// The C's iterative range stack: the same calls, in the recursion's order.
fn quick_sort(array: *[elements]c_int) void {
    assert(array.len == elements);
    var stack: [stack_frames]Range = undefined;
    var depth: usize = 0;
    stack[depth] = .{ .low = 0, .high = @intCast(elements - 1) };
    depth += 1;
    while (depth > 0) {
        depth -= 1;
        const range = stack[depth];
        assert(range.high < @as(c_int, @intCast(elements)));
        // The C's `if (low < high)`; an empty range recursed and returned.
        if (range.low >= range.high) continue;
        const pivot = partition(array, range.low, range.high);
        assert(pivot >= range.low and pivot <= range.high);
        // `quickSort(array, low, pi - 1)` runs before `(pi + 1, high)`, and a
        // LIFO stack returns a range only after everything pushed over it, so
        // the right range goes on first.
        push(&stack, &depth, range.low, pivot - 1);
        push(&stack, &depth, pivot + 1, range.high);
    }
    assert(depth == 0);
}

/// One suspended range: the two arguments of a `quickSort` call.
const Range = struct {
    low: c_int,
    high: c_int,
};

/// Pushes a range the C's recursion would still visit, in the C's order.
fn push(stack: *[stack_frames]Range, depth: *usize, low: c_int, high: c_int) void {
    assert(depth.* <= stack_frames);
    // `quickSort` with `low >= high` tested false and returned: nothing to do.
    if (low >= high) return;
    assert(low >= 0);
    assert(@as(usize, @intCast(high)) < elements);
    // Ranges on the stack are disjoint and non-empty, so at most `elements`
    // of them are live; `stack_frames` is larger. A full stack is a defect.
    assert(depth.* < stack_frames);
    stack[depth.*] = .{ .low = low, .high = high };
    depth.* += 1;
}

/// The C's `partition`: last-element pivot, `<=` keeps equal keys in place.
fn partition(array: *[elements]c_int, low: c_int, high: c_int) c_int {
    assert(low >= 0);
    assert(low < high);
    assert(@as(usize, @intCast(high)) < elements);
    const pivot = array[@intCast(high)];
    var boundary: c_int = low - 1;
    var scan: c_int = low;
    while (scan < high) : (scan += 1) {
        if (array[@intCast(scan)] > pivot) continue;
        boundary += 1;
        assert(boundary >= low and boundary <= scan);
        swap('I', &array[@intCast(boundary)], &array[@intCast(scan)]);
    }
    assert(boundary + 1 >= low and boundary + 1 <= high);
    swap('A', &array[@intCast(boundary + 1)], &array[@intCast(high)]);
    // Everything left of the pivot is `<=` it and everything right is `>`.
    assert(array[@intCast(boundary + 1)] == pivot);
    return boundary + 1;
}

/// The C's `printArray`: `%d  ` per element, then the newline.
fn print_array(array: *const [elements]c_int) void {
    assert(array.len == elements);
    // The printed report is the program's observable result, so the order it
    // claims is checked before a byte of it is written.
    assert(ascending(array));
    for (array) |value| {
        _ = printf("%d  ", value);
    }
    _ = printf("\n");
}

/// Whether the array is non-decreasing: the C's postcondition on `data`.
fn ascending(array: *const [elements]c_int) bool {
    assert(array.len == elements);
    // A sorted array starts at or below where it ends; the loop proves the rest.
    assert(array[0] <= array[elements - 1]);
    var index: usize = 1;
    while (index < elements) : (index += 1) {
        if (array[index - 1] > array[index]) return false;
    }
    return true;
}
