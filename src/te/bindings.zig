// SPDX-License-Identifier: Apache-2.0

//! Variable bindings: the stores a transition attaches to an active state.
//!
//! A `Store` pairs a name with the text bound to it. The engine keeps one chain
//! per active state per worker; `get_store` hands out a recycled record or a
//! fresh one, and `saveas`/`recall` add and look up pairs. The C's `recall`
//! also updates the reference pointers the matcher reports, so the port keeps
//! those writes in the same order.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// Returns a binding store, recycled from the worker's free list when possible.
/// The C's `get_store`; the record's `nxt` is left for the caller to set.
pub fn get_store(source: [*c]abi.Store, ix: c_int) [*c]abi.Store {
    assert(ix >= 0 and ix < abi.Ncore);
    const worker = &abi.thrl[@intCast(ix)];
    var store: [*c]abi.Store = undefined;
    if (worker.free_stored != null) {
        store = worker.free_stored;
        worker.free_stored = worker.free_stored.*.nxt;
        store.*.bdef = null;
        store.*.ref = null;
        store.*.aref = null;
    } else {
        store = abi.alloc_obj(abi.Store, ix, 102);
    }
    if (source != null) {
        store.*.name = source.*.name;
        store.*.text = source.*.text;
        store.*.bdef = source.*.bdef;
        store.*.ref = source.*.ref;
        store.*.aref = source.*.aref;
    }
    return store;
}

/// Returns the token bound to `name` on the current worker, or null.
pub export fn bound_prim(s: [*c]const u8, ix: c_int) [*c]abi.Prim {
    assert(s != null);
    assert(ix >= 0 and ix < abi.Ncore);
    if (abi.thrl != null) {
        var binding = abi.thrl[@intCast(ix)].e_bindings;
        while (binding != null) {
            if (abi.streq(s, binding.*.name)) return binding.*.bdef;
            binding = binding.*.nxt;
        }
    }
    return null;
}

/// Returns the text bound to `name` on the current worker, or the empty string.
pub export fn bound_text(s: [*c]const u8, ix: c_int) [*c]u8 {
    assert(s != null);
    assert(abi.thrl != null);
    assert(ix >= 0 and ix < abi.Ncore);
    var binding = abi.thrl[@intCast(ix)].e_bindings;
    while (binding != null) {
        if (abi.streq(s, binding.*.name)) return binding.*.text;
        binding = binding.*.nxt;
    }
    return @constCast("");
}

/// Creates a binding for `name`/`text`, unless the pair is already present.
pub fn saveas(state: [*c]abi.State, name: [*c]u8, text: [*c]u8, ix: c_int) [*c]abi.Store {
    assert(state != null);
    assert(name != null);
    assert(text != null);
    assert(ix >= 0 and ix < abi.Ncore);
    var binding = state.*.bindings[@intCast(ix)];
    while (binding != null) {
        if (abi.streq(binding.*.name, name) and abi.streq(binding.*.text, text)) return null;
        binding = binding.*.nxt;
    }
    const store = get_store(null, ix);
    store.*.name = name;
    store.*.text = text;
    store.*.bdef = abi.thrl[@intCast(ix)].q_now;
    store.*.nxt = null;
    return store;
}

/// Looks up a bound variable and updates the match references. A non-matching
/// transition removes the pairs it matched, exactly as the C does.
pub fn recall(state: [*c]abi.State, trans: [*c]abi.Trans, text: [*c]u8, ix: c_int) bool {
    assert(state != null);
    assert(trans != null);
    assert(trans.*.recall != null);
    assert(text != null);
    assert(ix >= 0 and ix < abi.Ncore);
    const name = trans.*.recall;
    if (trans.*.match != 0) {
        var binding = state.*.bindings[@intCast(ix)];
        while (binding != null) {
            if (abi.streq(binding.*.name, name) and abi.streq(binding.*.text, text)) {
                binding.*.ref = abi.thrl[@intCast(ix)].q_now;
                if (abi.thrl[@intCast(ix)].q_now != null) {
                    abi.thrl[@intCast(ix)].q_now.*.bound = binding.*.aref;
                }
                binding.*.aref = abi.thrl[@intCast(ix)].q_now;
                if (abi.verbose != 0) {
                    _ = abi.printf(">> matching var %s : %s\n", name, text);
                    _ = abi.printf(">> other bindings:\t");
                    var other = state.*.bindings[@intCast(ix)];
                    while (other != null) {
                        if (other != binding) {
                            _ = abi.printf("%s :: %s ", other.*.name, other.*.text);
                        }
                        other = other.*.nxt;
                    }
                    _ = abi.printf("<<\n");
                }
                return true;
            }
            binding = binding.*.nxt;
        }
        return false;
    }
    var matched: c_int = 0;
    var not_matched: c_int = 0;
    var binding = state.*.bindings[@intCast(ix)];
    while (binding != null) {
        if (abi.streq(binding.*.name, name) and abi.streq(binding.*.text, text)) {
            matched += 1;
        } else {
            not_matched += 1;
        }
        binding = binding.*.nxt;
    }
    if (matched > 0 and not_matched > 0) {
        var previous: [*c]abi.Store = null;
        var current = state.*.bindings[@intCast(ix)];
        while (current != null) {
            const next = current.*.nxt;
            if (abi.streq(current.*.name, name) and abi.streq(current.*.text, text)) {
                if (previous != null) {
                    previous.*.nxt = current.*.nxt;
                } else {
                    state.*.bindings[@intCast(ix)] = current.*.nxt;
                }
                matched -= 1;
                if (matched <= 0) break;
            } else {
                previous = current;
            }
            current = next;
        }
    }
    return not_matched > 0;
}
