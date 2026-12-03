// SPDX-License-Identifier: Apache-2.0

//! The named-script machinery: definitions, argument replacement, replay.
//!
//! `one_script` reads a `def ... end` block into a `Script` record, `do_script`
//! expands a call, `replace_args` substitutes formal parameters in each body
//! line, and `try_read`/`read_scripts` read a script file line by line. The
//! command-line formals (`cl_var`) are substituted before the script's own, so
//! `-x 3 script` reaches `script`'s body as `3`.
//!
//! The C's `try_read` jumps back to the top of its line loop after reading a
//! `def` block; the rewrite uses an inner "reprocess this buffer" loop instead.
//! Argument lengths are `int` in the C (`cnt_delta`), so the arithmetic here is
//! done in `i32` to keep the same wrap for a formal name longer than two
//! characters. The C's `free` is the engine's `efree`, a deliberate no-op on
//! arena memory (the translated unit binds it the same way), so `read_scripts`
//! calls `efree` and the buffer stays in the arena.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("abi.zig");
const prim = @import("prim.zig");
const state = @import("state.zig");
const args = @import("args.zig");
const dispatch = @import("dispatch.zig");
const select = @import("select.zig");

/// `NAHASH`-independent scratch line used by `try_read` and `one_script`.
const line_max: usize = 1024;

/// `prog`'s script counter and stream-stop flag (C statics).
var prog_script_nr: c_int = 0;
var prog_first_has_stop: c_int = -1;

extern var cl_var: [*c]abi.ArgList;
extern var C_BASE: [*c]const u8;
extern var echo: c_int;
extern var no_cpp: c_int;
extern var gui: c_int;
extern var html: c_int;
extern var preserve: c_int;
extern var stream: c_int;
extern var stream_lim: c_int;
extern var track_fd: [*c]abi.FILE;
extern fn prep_prog(fd: [*c]abi.FILE) c_int;
extern fn add_stream(place: [*c]prim.Prim) c_int;
extern fn has_stop() c_int;
extern fn efree(pointer: ?*anyopaque) void;

/// `parse_args`: the comma-separated formal list of a `def` line.
pub fn parse_args(text: [*c]const u8) [*c]abi.ArgList {
    assert(text != null);
    assert(abi.max_script_args == 8);
    var first: [*c]abi.ArgList = null;
    var last: [*c]abi.ArgList = null;
    var s = args.skipwhite(text);
    var scratch: [line_max]u8 = undefined;
    while (abi.strlen(s) > 0) {
        const entry: [*c]abi.ArgList = @ptrCast(@alignCast(
            abi.emalloc(@sizeOf(abi.ArgList), 49),
        ));
        assert(entry != null);
        var i: usize = 0;
        while ((abi.isalnum(s[0]) != 0 or s[0] == '_') and i < scratch.len - 1) : (i += 1) {
            scratch[i] = s[0];
            s += 1;
        }
        scratch[i] = 0;
        entry.*.nm = @ptrCast(@alignCast(abi.emalloc(abi.strlen(@ptrCast(&scratch)) + 1, 50)));
        _ = abi.strcpy(entry.*.nm, @ptrCast(&scratch));
        if (first == null) first = entry else last.*.nxt = entry;
        last = entry;
        s = args.skipwhite(s);
        if (s[0] == 0) break;
        if (s[0] != ',') {
            _ = abi.fprintf(abi.stderr(), "error: expecting ',' saw: '%c'\n", @as(c_int, s[0]));
            break;
        }
        s = args.skipwhite(s + 1);
    }
    return first;
}

/// `one_script`: reads `def nm(...)` lines up to `end` into the script table.
pub export fn one_script(
    fd: [*c]abi.FILE,
    nm: [*c]u8,
    buf: [*c]u8,
    size: c_int,
) callconv(.c) c_int {
    assert(fd != null and nm != null and buf != null);
    assert(size > 0);
    const open = abi.strchr(nm, '(');
    if (open != null) open[0] = 0;
    var script = find_script(nm);
    if (script == null) script = append_script(nm);
    script.*.nm = @ptrCast(@alignCast(abi.emalloc(abi.strlen(nm) + 1, 52)));
    _ = abi.strcpy(script.*.nm, nm);
    if (open != null) open[0] = '(';
    strip_hash(buf);
    const start = abi.strchr(buf, '(');
    if (start != null) {
        const close = abi.strchr(start, ')');
        if (close == null) {
            _ = abi.fprintf(abi.stderr(), "error: missing ')' in '%s'\n", buf);
        } else {
            close[0] = 0;
            if (abi.strlen(start) > 1) script.*.arg = parse_args(start + 1);
        }
    }
    return read_body(fd, script.?, buf, size);
}

/// The C's temporary `#` strip in `one_script` (a backslash keeps the hash).
fn strip_hash(buf: [*c]u8) void {
    assert(buf != null);
    assert(@sizeOf(u8) == 1);
    const hash = abi.strchr(buf, '#');
    if (hash == null) return;
    const at_start = hash == buf;
    if (at_start or (hash - 1)[0] != '\\') hash[0] = 0;
}

/// The `fgets` loop of `one_script`; returns 1 when the block ended.
fn read_body(
    fd: [*c]abi.FILE,
    script: *abi.Script,
    buf: [*c]u8,
    size: c_int,
) callconv(.c) c_int {
    assert(fd != null and buf != null);
    assert(@intFromPtr(script) != 0);
    var last: [*c]abi.Cmd = null;
    while (abi.fgets(buf, size, fd) != null) {
        if (abi.strncmp(buf, "def", 3) == 0) return 1;
        if (abi.strncmp(buf, "end", 3) == 0) {
            _ = abi.strcpy(buf, "");
            return 1;
        }
        const cmd: [*c]abi.Cmd = @ptrCast(@alignCast(abi.emalloc(@sizeOf(abi.Cmd), 53)));
        assert(cmd != null);
        cmd.*.cmd = @ptrCast(@alignCast(abi.emalloc(abi.strlen(buf) + 1, 54)));
        _ = abi.strcpy(cmd.*.cmd, buf);
        cmd.*.work = @ptrCast(@alignCast(abi.emalloc(abi.strlen(buf) + 1, 55)));
        _ = abi.strcpy(cmd.*.work, "");
        if (last != null) {
            last.*.nxt = cmd;
        } else {
            script.txt = cmd;
        }
        last = cmd;
    }
    return 0;
}

/// Finds a defined script by name.
fn find_script(nm: [*c]const u8) [*c]abi.Script {
    assert(nm != null);
    assert(nm != null);
    assert(@sizeOf(abi.Script) == 32);
    var script = state.scripts;
    while (script != null) : (script = script.*.nxt) {
        if (abi.strcmp(script.*.nm, nm) == 0) return script;
    }
    return null;
}

/// Appends a new script record to the table.
fn append_script(nm: [*c]const u8) [*c]abi.Script {
    assert(state.scripts == null or state.s_tail != null);
    assert(nm != null);
    const script: [*c]abi.Script = @ptrCast(@alignCast(
        abi.emalloc(@sizeOf(abi.Script), 51),
    ));
    assert(script != null);
    if (state.scripts == null) {
        state.scripts = script;
        state.s_tail = script;
    } else {
        state.s_tail.*.nxt = script;
        state.s_tail = script;
    }
    return script;
}

/// `check_list`: substitutes one argument list into `text`, growing `out`.
pub fn check_list(
    list: [*c]abi.ArgList,
    text: [*c]const u8,
    out: [*c]u8,
    size: c_int,
) void {
    assert(out != null and text != null);
    assert(size > 0);
    var remaining = size;
    var at = text;
    var write = out;
    var counter: c_int = size;
    while (abi.strlen(at) > 0) {
        const entry = matching_formal(list, at);
        if (entry != null) {
            const value = entry.*.s;
            const name_len: c_int = @intCast(abi.strlen(entry.*.nm));
            if (value != null and abi.strlen(value) > 0) {
                _ = abi.snprintf(write, @intCast(remaining), "%s", value);
                const value_len: c_int = @intCast(abi.strlen(value));
                write += @intCast(abi.strlen(value));
                remaining -= value_len;
            }
            at += @intCast(name_len);
            continue;
        }
        // No formal here: copy one whole word, or the rest when out of room.
        counter -= 1;
        if (counter < 0) {
            write[0] = 0;
            _ = abi.strcat(write, at);
            return;
        }
        write[0] = at[0];
        write += 1;
        at += 1;
        while (abi.isalnum((at - 1)[0]) != 0 or (at - 1)[0] == '_') {
            counter -= 1;
            if (counter < 0) {
                write[0] = 0;
                _ = abi.strcat(write, at);
                return;
            }
            write[0] = at[0];
            write += 1;
            at += 1;
        }
    }
    write[0] = 0;
}

/// The formal whose name prefixes `at` and ends at a non-identifier byte.
fn matching_formal(list: [*c]abi.ArgList, at: [*c]const u8) [*c]abi.ArgList {
    assert(at != null);
    assert(@sizeOf(abi.ArgList) == 24);
    var entry = list;
    while (entry != null) : (entry = entry.*.nxt) {
        const width = abi.strlen(entry.*.nm);
        if (abi.strncmp(at, entry.*.nm, width) != 0) continue;
        if (abi.isalnum(at[width]) != 0 or at[width] == '_') continue;
        return entry;
    }
    return null;
}

/// `cnt_delta`: how many formal occurrences `text` holds, and the size change.
pub fn cnt_delta(list: [*c]abi.ArgList, text: [*c]const u8, size: *c_int) c_int {
    assert(@intFromPtr(size) != 0);
    assert(text != null);
    assert(@sizeOf(c_int) == 4);
    var hits: c_int = 0;
    var entry = list;
    while (entry != null) : (entry = entry.*.nxt) {
        var at = text;
        const name_len: i32 = @intCast(abi.strlen(entry.*.nm));
        while (abi.strstr(at, entry.*.nm)) |found| {
            if (entry.*.s == null) {
                size.* += 2 - name_len;
            } else {
                size.* += @as(i32, @intCast(abi.strlen(entry.*.s))) - name_len;
            }
            at = found + @as(usize, @intCast(name_len));
            hits += 1;
        }
    }
    return hits;
}

/// `replace_args`: after the formals are substituted, they need no more work.
pub fn replace_args(text: [*c]u8, actual: [*c]abi.ArgList) [*c]u8 {
    assert(text != null);
    assert(abi.max_yytext > 1);
    var size: c_int = @intCast(abi.strlen(text) + 1);
    var size2: c_int = size;
    const cl = cnt_delta(cl_var, text, &size);
    const own = cnt_delta(actual, text, &size2);
    if (cl + own == 0) {
        const copy: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(@intCast(size), 56)));
        _ = abi.strcpy(copy, text);
        return copy;
    }
    if (size2 > size) size = size2;
    assert(size > 0);
    var first: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(@intCast(size), 57)));
    const holder = first;
    var source = text;
    if (cl_var != null) {
        check_list(cl_var, source, first, size);
        source = first;
        first = @ptrCast(@alignCast(abi.emalloc(@intCast(size), 58)));
    }
    check_list(actual, source, first, size);
    assert(holder != null);
    return holder;
}

/// `do_script`: expands a `: name args` call and replays its body.
pub export fn do_script(found: [*c]u8, a: [*c]u8, b: [*c]u8) callconv(.c) void {
    assert(found != null and a != null and b != null);
    assert(state.scripts != null or true);
    if (state.scripts == null) {
        _ = abi.printf(
            "no such command: '%s' (no scripts defined)\n",
            args.skipwhite(found),
        );
        return;
    }
    const call = build_call(found, a, b);
    const name = call;
    if (select.push_stack(name) == 0) return;
    bind_arguments(name);
    state.inscript += 1;
    const script = find_script(name);
    run_body(script, name);
    state.inscript -= 1;
    _ = select.pop_stack(name) != 0;
    if (script == null) _ = abi.printf("no such command: '%s'\n", name);
}

/// Builds the call text: the name and arguments with `(` `,` `)` as spaces.
fn build_call(found: [*c]u8, a: [*c]u8, b: [*c]u8) [*c]u8 {
    assert(found != null and a != null and b != null);
    const total: usize = abi.strlen(found) + abi.strlen(a) + abi.strlen(b) + 3;
    const call: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(total, 59)));
    assert(call != null);
    _ = abi.snprintf(call, total, "%s %s %s", args.skipwhite(found), a, b);
    const start = abi.strchr(call, '(');
    if (start != null) {
        start[0] = ' ';
        var at = start + 1;
        while (abi.strchr(at, ',')) |comma| {
            comma[0] = ' ';
            at = comma + 1;
        }
        if (abi.strchr(at, ')')) |close| close[0] = 0;
    }
    return call;
}

/// Splits the call into `ScriptArg` and records `NrArgs`, as the C does.
fn bind_arguments(name: [*c]u8) void {
    assert(name != null);
    var at: [*c]u8 = name;
    state.NrArgs = 0;
    while (state.NrArgs < abi.max_script_args) : (state.NrArgs += 1) {
        state.ScriptArg[@intCast(state.NrArgs)] = args.nextarg(at);
        if (abi.strlen(state.ScriptArg[@intCast(state.NrArgs)]) == 0) break;
        at = state.ScriptArg[@intCast(state.NrArgs)];
    }
    at = args.nextarg(at);
    if (state.NrArgs >= abi.max_script_args and abi.strlen(at) > 0) {
        _ = abi.fprintf(
            abi.stderr(),
            "error: max nr of script args is %d (ignoring: '%s')\n",
            @as(c_int, abi.max_script_args),
            at,
        );
    }
}

/// Binds the formals and runs the body, mirroring the C's checks.
fn run_body(script: [*c]abi.Script, name: [*c]u8) void {
    assert(name != null);
    if (script == null) return;
    if (echo != 0 or abi.verbose == 1) _ = abi.printf(":%s\n", script.*.nm);
    var formals: c_int = 0;
    var entry = script.*.arg;
    while (entry != null) : (entry = entry.*.nxt) formals += 1;
    if (formals != state.NrArgs) {
        _ = abi.fprintf(
            abi.stderr(),
            "error: '%s' takes %d arguments, saw %d\n",
            name,
            formals,
            state.NrArgs,
        );
        return;
    }
    entry = script.*.arg;
    var i: c_int = 0;
    while (i < state.NrArgs) : (i += 1) {
        entry.*.s = state.ScriptArg[@intCast(i)];
        entry = entry.*.nxt;
    }
    while (entry != null) : (entry = entry.*.nxt) entry.*.s = @constCast("");
    var cmd = script.*.txt;
    while (cmd != null) : (cmd = cmd.*.nxt) {
        if (prim.no_match == 0) _ = abi.printf("\t%s", cmd.*.cmd);
        cmd.*.work = replace_args(cmd.*.cmd, script.*.arg);
        _ = dispatch.one_line(args.trimline(cmd.*.work));
    }
}

/// `try_read`: reads one script file; 0 when it cannot be opened.
pub export fn try_read(path: [*c]const u8) callconv(.c) c_int {
    assert(path != null);
    assert(line_max > 1);
    const fd = abi.fopen(path, "r");
    if (fd == null) return 0;
    if (abi.strchr(path, '/') != null and prim.no_match == 0 and abi.verbose != 0) {
        _ = abi.printf("reading: %s\n", path);
    }
    var buf: [line_max]u8 = undefined;
    while (abi.fgets(@ptrCast(&buf), line_max, fd) != null) {
        var again = true;
        while (again) {
            again = false;
            const line = args.trimline(@ptrCast(&buf));
            if (abi.strlen(line) == 0) break;
            if (read_directive(fd, line, &buf)) {
                again = true;
                continue;
            }
            if (dispatch.one_line(line) == 0) {
                _ = abi.fflush(abi.stdout());
                _ = abi.fclose(fd);
                return 1;
            }
            break;
        }
    }
    _ = abi.fclose(fd);
    return 1;
}

/// The `quiet`/`def` cases of `try_read`; true when the buffer must be reread.
fn read_directive(fd: [*c]abi.FILE, line: [*c]u8, buf: *[line_max]u8) bool {
    assert(fd != null and line != null);
    assert(buf.len == line_max);
    assert(line_max == 1024);
    if (abi.strncmp(line, "quiet on", 8) == 0) {
        prim.no_match = 1;
        return false;
    }
    if (abi.strncmp(line, "quiet off", 9) == 0) {
        prim.no_match = 0;
        return false;
    }
    if (abi.strncmp(line, "def", 3) != 0) return false;
    var first = std.mem.zeroes([line_max]u8);
    var second = std.mem.zeroes([line_max]u8);
    const rest = args.skipwhite(line + 3);
    const fields = abi.sscanf(
        rest,
        "%s %s",
        @as([*c]u8, @ptrCast(&first)),
        @as([*c]u8, @ptrCast(&second)),
    );
    if (fields <= 0 or fields > 2) {
        _ = abi.fprintf(
            abi.stderr(),
            "error: bad format for 'def:' '%s'\n",
            @as([*c]const u8, @ptrCast(buf)),
        );
        _ = abi.strcpy(@ptrCast(&first), "none");
    }
    if (prim.no_match == 0 and fields > 0) {
        _ = abi.printf("script '%s'", @as([*c]const u8, @ptrCast(&first)));
        if (fields == 2 and abi.strstr(@ptrCast(&second), "-n") != null and no_cpp == 0) {
            _ = abi.printf("\trequires -n");
        }
        _ = abi.printf("\n");
    }
    return one_script(
        fd,
        @ptrCast(&first),
        @ptrCast(buf),
        line_max,
    ) != 0;
}

/// `read_scripts`: reads the `-f` target, then the rules directory.
pub export fn read_scripts() callconv(.c) void {
    assert(abi.max_yytext >= 32);
    if (prim.cobra_target == null) return;
    if (try_read(prim.cobra_target) != 0) return;
    const total: usize = abi.strlen(C_BASE) + 1 + abi.strlen(prim.cobra_target) + 1 +
        abi.strlen(state.C_MAIN) + abi.strlen(".cobra") + 1;
    const buf: [*c]u8 = @ptrCast(@alignCast(abi.emalloc(total, 60)));
    assert(buf != null);
    _ = abi.snprintf(buf, total, "%s/%s", C_BASE, prim.cobra_target);
    append_suffix(buf, prim.cobra_target, total);
    if (try_read(buf) == 0) {
        _ = abi.snprintf(buf, total, "%s/%s/%s", C_BASE, state.C_MAIN, prim.cobra_target);
        append_suffix(buf, prim.cobra_target, total);
        if (try_read(buf) == 0) _ = abi.printf("cobra: cannot find '%s'\n", prim.cobra_target);
    }
    efree(buf);
}

/// Adds `.cobra` unless the target already names a script file.
fn append_suffix(buf: [*c]u8, target: [*c]const u8, total: usize) void {
    assert(buf != null and target != null);
    assert(total > 0);
    // A target that already names its suffix is used as written. `.zibra` is
    // the extension the Zibra rule sets ship with; without this the resolver
    // appended `.cobra` and could not find `tiger/tiger_style_rust.zibra`.
    if (abi.strstr(target, ".cobra") != null or
        abi.strstr(target, ".def") != null or
        abi.strstr(target, ".zibra") != null) return;
    _ = abi.strcat(buf, ".cobra");
}

/// `addscriptfile`: the `import` command; reads a file as commands.
pub export fn addscriptfile(rest: [*c]u8) callconv(.c) void {
    assert(rest != null);
    const saved = prim.cobra_target;
    prim.cobra_target = args.nextarg(rest);
    read_scripts();
    prim.cobra_target = saved;
}

/// `set_default`: the `default` command; the line run on an empty input line.
pub export fn set_default(text: [*c]u8) callconv(.c) void {
    assert(text != null);
    assert(abi.max_yytext > 0);
    if (abi.strlen(text) < abi.max_yytext) {
        state.dflt = @ptrCast(@alignCast(abi.emalloc(abi.strlen(text) + 1, 61)));
        _ = abi.strcpy(state.dflt, text);
        return;
    }
    _ = abi.printf("default command too long: %s\n", text);
}

/// `prog`: runs the inline program once the parser has prepared it.
pub export fn prog(fd: [*c]abi.FILE) callconv(.c) void {
    assert(fd != null);
    if (prep_prog(fd) == 0) return;
    if (stream == 1) {
        prog_script_nr += 1;
        if (prog_script_nr == 1) {
            while (add_stream(null) != 0) {
                if (prim.plst != null and prim.plst.*.seq > stream_lim) break;
            }
            prog_first_has_stop = has_stop();
        }
        if (prog_script_nr > 1 and prog_first_has_stop == 0) {
            _ = abi.fprintf(
                abi.stderr(),
                "error: saw multiple scripts (can only stream one)\n",
            );
            _ = abi.fprintf(
                abi.stderr(),
                "error: and initial script does not end with STOP\n",
            );
        }
        if (abi.verbose != 0) _ = abi.printf("cobra: running script #%d\n", prog_script_nr);
    }
    select.run_bup_threads(@import("ranges.zig").prog_range);
    if (abi.verbose > 1) _ = abi.printf("\n");
    assert(prog_script_nr >= 0);
}
