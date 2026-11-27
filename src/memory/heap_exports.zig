// SPDX-License-Identifier: Apache-2.0

//! The C ABI surface of the hand-written heap.
//!
//! `heap.zig` owns the state and the allocator logic; this file only re-exports
//! it under the names `cobra_heap.c` used. Keeping the wrappers separate keeps
//! each module under the Tiger Style line limit and makes the symbol set easy
//! to compare with the generated unit.

const heap = @import("heap.zig");

pub export fn memusage() void {
    heap.engine_heap.memusage();
}

pub export fn efree(ptr: ?*anyopaque) void {
    heap.engine_heap.efree(ptr);
}

pub export fn emalloc(size: usize, caller: c_int) ?*anyopaque {
    return heap.engine_heap.emalloc(size, caller);
}

pub export fn ini_heap() void {
    heap.engine_heap.ini_heap();
}

pub export fn hmalloc(size: usize, ix: c_int, caller: c_int) [*c]usize {
    return heap.engine_heap.hmalloc(size, ix, caller);
}

pub export fn ini_lock() void {
    heap.engine_heap.ini_lock();
}

pub export fn have_lock(ix: c_int) c_int {
    return heap.engine_heap.have_lock(ix);
}

pub export fn do_lock(ix: c_int, caller: c_int) void {
    heap.engine_heap.do_lock(ix, caller);
}

pub export fn do_unlock(ix: c_int, caller: c_int) void {
    heap.engine_heap.do_unlock(ix, caller);
}

pub export fn lock_print(who: c_int) void {
    heap.engine_heap.lock_print(who);
}

pub export fn unlock_print(who: c_int) void {
    heap.engine_heap.unlock_print(who);
}

pub export fn lock_other(who: c_int) void {
    heap.engine_heap.lock_other(who);
}

pub export fn unlock_other(who: c_int) void {
    heap.engine_heap.unlock_other(who);
}

pub export fn ini_timers() void {
    heap.engine_heap.ini_timers();
}

pub export fn start_timer(ix: c_int) void {
    heap.engine_heap.start_timer(ix);
}

pub export fn stop_timer(cid: c_int, always: c_int, label: [*c]const u8) void {
    heap.engine_heap.stop_timer(cid, always, label);
}
