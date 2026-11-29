// SPDX-License-Identifier: Apache-2.0

//! Tool configuration: where the rules live, `-configure`, and `-l`.
//!
//! `set_base` finds the installation: `$C_TMP` and `$C_BASE` override, and
//! otherwise `~/.cobra` (one `Rules: <dir>` line, one optional `ncore: <n>`)
//! is read. `do_configure` writes that file, and `list_checkers` is `-l`'s
//! output — `ls` on the installation's `main` directory through the shell, as
//! the C does, so the same `sort`/`sed` pipeline decides the listing.
//!
//! Every allocation uses the C's caller id, because `-MaxMem` accounting is
//! compared with the reference; the blocks are never freed (`emalloc` cannot).
//! `getenv` returns the C string owned by libc; the port copies it exactly as
//! the C did before storing it in `C_TMP`/`C_BASE`.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");

/// `char buf[1024]`, the C's line buffer in both readers.
const buffer_max: usize = 1024;
/// Longest `-configure` directory the C's `%s/basic.cobra` message prints.
const configure_max: usize = 4096;

/// `set_base`: true when `C_BASE` names an installation (more than one byte).
pub fn set_base() c_int {
    assert(abi.C_BASE != null);
    assert(abi.C_TMP != null);
    if (abi.getenv("C_TMP")) |value| {
        abi.C_TMP = copy(value, 27);
        if (abi.verbose != 0) {
            _ = abi.printf("cobra: using env variable $C_TMP=%s\n", abi.C_TMP);
        }
    }
    if (abi.getenv("C_BASE")) |value| {
        abi.C_BASE = copy(value, 28);
        if (abi.verbose != 0) {
            _ = abi.printf("cobra: using env variable $C_BASE=%s\n", abi.C_BASE);
        }
        return @intFromBool(abi.strlen(abi.C_BASE) > 1);
    }
    const home = abi.getenv("HOME") orelse return 0;
    return read_home_config(home);
}

/// Reads `$HOME/.cobra`; a missing file is "not configured", not an error.
fn read_home_config(home: [*c]const u8) c_int {
    assert(home != null);
    assert(abi.strlen(home) < configure_max);
    const path = join(home, "/.cobra", 29);
    const file = abi.fopen(path, "r") orelse return 0;
    var buffer: [buffer_max]u8 = undefined;
    while (abi.fgets(&buffer, @intCast(buffer_max), file) != null) {
        cut_line_end(&buffer);
        if (abi.strncmp(&buffer, "Rules:", 6) == 0) {
            abi.C_BASE = copy(skip_blanks(&buffer, 6), 30);
        }
        if (abi.strncmp(&buffer, "ncore:", 6) == 0) {
            abi.Ncore = abi.atoi(skip_blanks(&buffer, 6));
        }
    }
    _ = abi.fclose(file);
    return @intFromBool(abi.strlen(abi.C_BASE) > 1);
}

/// `-configure dir`: record `dir` as the installation in `~/.cobra`.
pub fn do_configure(directory: [*c]const u8) c_int {
    if (directory == null or abi.strlen(directory) == 0) {
        _ = abi.fprintf(abi.stderr(), "usage: cobra -configure dirname\n");
        return 1;
    }
    // The C allocates and formats the probe name, then opens the directory
    // itself; the allocation stays because its caller id is counted.
    const probe = join(directory, "/basic.cobra", 31);
    if (abi.fopen(directory, "r") == null) {
        _ = abi.fprintf(abi.stderr(), "cobra: cannot find '%s/basic.cobra'\n", directory);
        return failed();
    }
    assert(probe != null);
    const home = abi.getenv("HOME") orelse {
        _ = abi.fprintf(abi.stderr(), "cobra: env variable $HOME not set\n");
        return failed();
    };
    const path = join(home, "/.cobra", 32);
    const file = abi.fopen(path, "w") orelse {
        abi.perror("fopen");
        _ = abi.fprintf(abi.stderr(), "cobra: cannot create ~/.cobra\n");
        return failed();
    };
    _ = abi.fprintf(file, "Rules: %s/rules\n", directory);
    _ = abi.fprintf(file, "# ncore: 1\n");
    _ = abi.fclose(file);
    _ = abi.fprintf(abi.stderr(), "cobra: configuration completed\n");
    return 0;
}

/// `-l`: print the checks in the installation's `main` directory.
pub fn list_checkers() void {
    assert(abi.C_BASE != null);
    var buffer: [buffer_max]u8 = undefined;
    _ = abi.printf("predefined checks include:\n");
    _ = abi.snprintf(&buffer, buffer_max, "ls %s/main > ._cobra_tmp_", abi.C_BASE);
    if (abi.system(&buffer) >= 0) {
        _ = abi.snprintf(
            &buffer,
            buffer_max,
            "sort ._cobra_tmp_ | grep -v -e .def$ | sed 's;^;  ;'",
        );
        if (abi.system(&buffer) < 0) abi.perror("lib");
    }
    _ = abi.unlink("._cobra_tmp_");
}

/// The two `-configure` failures print one shared final line.
fn failed() c_int {
    assert(abi.stderr() != null);
    _ = abi.fprintf(abi.stderr(), "cobra: configuration failed\n");
    return 1;
}

/// Copies `text` into a fresh block with the C's caller id.
fn copy(text: [*c]const u8, caller: c_int) [*c]u8 {
    assert(text != null);
    assert(caller > 0);
    const size = abi.strlen(text) + 1;
    const block: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(size, caller).?));
    assert(block != null);
    _ = abi.strcpy(block, text);
    return block;
}

/// `"%s%s"`, the two paths `set_base` and `do_configure` build.
fn join(base: [*c]const u8, suffix: [*c]const u8, caller: c_int) [*c]u8 {
    assert(base != null);
    assert(suffix != null);
    const size = abi.strlen(base) + abi.strlen(suffix) + 1;
    const path: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(size, caller).?));
    assert(path != null);
    _ = abi.snprintf(path, size, "%s%s", base, suffix);
    return path;
}

/// The first non-blank byte after `offset`, the C's `while (is_blank(*h)) h++`.
fn skip_blanks(buffer: *const [buffer_max]u8, offset: usize) [*c]const u8 {
    assert(offset < buffer_max);
    const text: [*c]const u8 = @ptrCast(buffer);
    var index = offset;
    while (text[index] == ' ' or text[index] == '\t') index += 1;
    assert(index < buffer_max);
    return text + index;
}

/// The C's two trailing-newline cuts: `\n` first, then `\r`.
fn cut_line_end(buffer: *[buffer_max]u8) void {
    assert(@intFromPtr(buffer) != 0);
    const text: [*c]u8 = @ptrCast(buffer);
    if (abi.strrchr(text, '\n')) |cut| cut.* = 0;
    if (abi.strrchr(text, '\r')) |cut| cut.* = 0;
}
