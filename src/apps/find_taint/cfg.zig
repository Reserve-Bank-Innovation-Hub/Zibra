// SPDX-License-Identifier: Apache-2.0

//! `find_taint_cfg.c`: the rule tables read from `$C_BASE` or `--cfg`.
//!
//! Five lists — taint sources, importers, propagators, ignored functions and
//! targets — are read from one text file, section by section, into a chain per
//! list, most recently read first. The chains are the interface: `to_ignore`,
//! `cfg_ignore`, `is_propagator`, `handle_targets` and `handle_propagators`
//! all walk one of them, and the C let those walkers live in other units, so
//! the heads are reachable through `entries` rather than duplicated.
//!
//! Two details of the C are kept because they are observable:
//!
//!   * a `<name>` line in the propagators/targets sections is read with
//!     `sscanf("%s %d %d")` and a missing number leaves the *previous* line's
//!     value in place (the C reuses `from`/`into` across iterations), so the
//!     numbers are those of the last line that gave them;
//!   * the format-string walkers in `mark_str_args` advance two bytes past the
//!     `%` before looking at the conversion letter, which is what the pinned C
//!     does; a `%s` argument is therefore only marked when the format holds
//!     `%%s`. The port reproduces the walk, not the intention.

const std = @import("std");
const assert = std.debug.assert;
const engine = @import("engine.zig");
const state = @import("state.zig");
const tbl = @import("tbl.zig");

const Prim = engine.Prim;
const token = engine.token;

/// `enum ConfigTypes`: the five sections of the configuration file.
pub const taint_sources: c_int = 0;
pub const importers: c_int = 1;
pub const propagators: c_int = 2;
pub const ignore_list: c_int = 3;
pub const targets: c_int = 4;
pub const none: c_int = 5;

/// `struct ConfigDefs`: one configured name.
pub const ConfigDefs = extern struct {
    /// The name as the file spelled it (copied with `emalloc`).
    nm: [*c]u8,
    /// The optional function a taint source is limited to.
    fct: [*c]u8,
    /// The argument number the name reads from.
    from: c_int,
    /// The argument number the name writes into.
    into: c_int,
    nxt: [*c]ConfigDefs,
};

/// `struct ConfigMap`: one section heading and the list it selects.
const ConfigMap = struct { heading: [*:0]const u8, section: c_int };

const configmap = [_]ConfigMap{
    .{ .heading = "Taint Sources", .section = taint_sources },
    .{ .heading = "Importers", .section = importers },
    .{ .heading = "Propagators", .section = propagators },
    .{ .heading = "Ignore", .section = ignore_list },
    .{ .heading = "Targets", .section = targets },
};

/// `ConfigDefs *configged[NONE]`: one chain per section, newest first.
pub export var configged = [_][*c]ConfigDefs{ null, null, null, null, null };

/// The chain of one section, for the callers in the other units.
pub fn entries(section: c_int) [*c]ConfigDefs {
    assert(section >= 0);
    assert(section < none);
    return configged[@intCast(section)];
}

/// The C's section index for a table row; used by the messages.
fn heading(section: c_int) [*:0]const u8 {
    assert(section >= 0);
    assert(section < none);
    return configmap[@intCast(section)].heading;
}

/// `flag_problems()`: report the first name that appears twice in a section.
fn flag_problems() c_int {
    assert(none == configmap.len);
    assert(configmap.len > 0);
    var section: c_int = 0;
    while (section < none) : (section += 1) {
        var left = entries(section);
        while (left != null) : (left = left.*.nxt) {
            var right = left.*.nxt;
            while (right != null) : (right = right.*.nxt) {
                if (engine.strcmp(left.*.nm, right.*.nm) != 0) continue;
                _ = engine.fprintf(
                    engine.stderr(),
                    "duplicate entry '%s' under %s\n",
                    left.*.nm,
                    heading(section),
                );
                // Only the first one in the list counts.
                return 0;
            }
        }
    }
    return 1;
}

/// `show_configs(fd)`: the `-v` dump of what was read.
fn show_configs(fd: [*c]engine.File) void {
    assert(fd != null);
    assert(configmap.len > 0);
    _ = engine.fprintf(fd, "taint_config: configuration data read:\n");
    _ = engine.fprintf(fd, "#  propagators format:\n");
    _ = engine.fprintf(fd, "#\tfct_name\tsource\tdest\n");
    _ = engine.fprintf(fd, "#  importers format:\n");
    _ = engine.fprintf(fd, "#\tfct_name\tsource of tainted data\n");
    _ = engine.fprintf(fd, "#  targets format:\n");
    _ = engine.fprintf(fd, "#\tfct_name\tvulnerable arg\n");
    var section: c_int = 0;
    while (section < none) : (section += 1) {
        _ = engine.fprintf(fd, "%s\n", heading(section));
        var entry = entries(section);
        while (entry != null) : (entry = entry.*.nxt) {
            _ = engine.fprintf(fd, "\t%s", entry.*.nm);
            if (entry.*.from != 0) {
                _ = engine.fprintf(fd, "\t%d", entry.*.from);
                if (entry.*.into != 0) _ = engine.fprintf(fd, "\t%d", entry.*.into);
            }
            _ = engine.fprintf(fd, "\n");
        }
    }
}

/// `new_config(nm, curtype, from, into)`: prepend a configured name.
fn new_config(nm: [*c]const u8, section: c_int, from: c_int, into: c_int) *ConfigDefs {
    assert(nm != null);
    assert(section >= 0 and section < none);
    const raw = engine.emalloc(@sizeOf(ConfigDefs), 14) orelse
        @panic("find_taint: no memory for a config entry");
    const entry: *ConfigDefs = @ptrCast(@alignCast(raw));
    const length = engine.strlen(nm);
    const copy: [*c]u8 = @ptrCast(@alignCast(engine.emalloc(length + 1, 15) orelse
        @panic("find_taint: no memory for a config name")));
    _ = engine.strcpy(copy, nm);
    entry.* = .{
        .nm = copy,
        .fct = null,
        .from = from,
        .into = into,
        .nxt = configged[@intCast(section)],
    };
    configged[@intCast(section)] = entry;
    if (engine.verbose != 0) {
        _ = engine.fprintf(engine.stderr(), "'%s' add '%s'\n", heading(section), nm);
    }
    return entry;
}

/// `markit(q, m)`: mark the argument as an external source.
fn markit(q: *Prim, m: c_int) void {
    assert(@intFromPtr(q) != 0);
    assert(m != 0);
    const at = q;
    state.mark_or(at, state.external_source);
    if (engine.verbose > 1) {
        _ = engine.fprintf(
            engine.stderr(),
            "%s:%d: marked gets arg '%s' (+%d)\n",
            at.fnm,
            at.lnr,
            at.txt,
            m,
        );
    }
}

/// `mark_str_args(q, r, m)`: mark the arguments a format string selects.
///
/// `q` is the format string, `r` closes the argument list. The walk advances
/// two bytes past each `%` before reading the conversion letter, exactly as
/// the pinned C does (see the module comment).
fn mark_str_args(q_in: *Prim, r: *Prim) c_int {
    assert(@intFromPtr(q_in) != 0);
    assert(@intFromPtr(r) != 0);
    var q: ?*Prim = q_in;
    var text: [*c]u8 = @ptrCast(state.c_text(q_in));
    var cnt: c_int = 0;
    while (true) {
        q = q.?.nxt;
        if (q == null or state.is_type(q.?, "ident") or q.?.seq >= r.seq) break;
    }
    while (q != null and q.?.seq < r.seq) {
        text = engine.strchr(text, '%') orelse break;
        text += 1;
        text += 1;
        switch (text[0]) {
            '%' => text += 1,
            's' => {
                state.mark_or(q.?, state.external_source);
                cnt += 1;
                if (engine.verbose > 1) {
                    _ = engine.fprintf(
                        engine.stderr(),
                        "%s:%d: marked scanf arg '%s' (+%d)\n",
                        q.?.fnm,
                        q.?.lnr,
                        q.?.txt,
                        state.external_source,
                    );
                }
                q = next_from(q, r);
            },
            else => q = next_from(q, r),
        }
    }
    return cnt;
}

/// `in_context(p, f)`: is `p` inside the body of function `f`?
fn in_context(p_in: *Prim, f: [*c]const u8) c_int {
    assert(@intFromPtr(p_in) != 0);
    assert(none == configmap.len);
    if (f == null) return 1;
    var p: ?*Prim = p_in;
    if (p.?.curly <= 0) return 0;
    while (p != null and p.?.curly > 0) p = p.?.prv;
    while (p != null and !state.is_text(p.?, ")")) p = p.?.prv;
    if (p == null) return 0;
    const close_paren = p.?;
    if (close_paren.jmp == null) return 0;
    const name = (close_paren.jmp.?).prv orelse token.die_like_c();
    return @intFromBool(engine.strcmp(name.txt, f) == 0);
}

/// `get_base()`: `$C_BASE` with the trailing `/rules` removed.
fn get_base() [*c]u8 {
    const suffix = "/configs/taint_cfg.txt";
    const prefix = "/rules";
    assert(engine.C_BASE != null);
    assert(prefix.len == 6);
    const base = engine.strlen(engine.C_BASE);
    const wanted = @as(isize, @intCast(base)) - @as(isize, @intCast(prefix.len)) +
        @as(isize, @intCast(suffix.len)) + 1;
    const size: usize = @intCast(@max(wanted, 1));
    const raw = engine.emalloc(size, 16) orelse @panic("find_taint: no memory for the config path");
    const buffer: [*c]u8 = @ptrCast(@alignCast(raw));
    _ = engine.strcpy(buffer, engine.C_BASE);
    const cut = engine.strstr(buffer, prefix) orelse {
        _ = engine.fprintf(engine.stderr(), "could not locate rules directory\n");
        return null;
    };
    cut[0] = 0;
    return buffer;
}

/// `handle_taintsources(p)`: mark a configured external source.
pub fn handle_taintsources(p_in: [*c]Prim) c_int {
    assert(engine.Ncore >= 1);
    assert(configmap.len == none);
    const p = engine.ptr(p_in) orelse return 0;
    var cnt: c_int = 0;
    var entry = entries(taint_sources);
    while (entry != null) : (entry = entry.*.nxt) {
        if (engine.strcmp(p.txt, entry.*.nm) != 0) continue;
        if (in_context(p, entry.*.fct) == 0) continue;
        state.mark_or(p, state.external_source);
        cnt += 1;
        if (engine.verbose > 1) {
            _ = engine.fprintf(
                engine.stderr(),
                "%s:%d: marked '%s' (+%d)\n",
                p.fnm,
                p.lnr,
                p.txt,
                state.external_source,
            );
        }
    }
    return cnt;
}

/// `handle_importers(p)`: mark the argument an importing call fills.
pub fn handle_importers(p_in: [*c]Prim) c_int {
    assert(engine.Ncore >= 1);
    assert(none == configmap.len);
    const p = engine.ptr(p_in) orelse return 0;
    var cnt: c_int = 0;
    var entry = entries(importers);
    while (entry != null) : (entry = entry.*.nxt) {
        if (engine.strcmp(p.txt, entry.*.nm) != 0) continue;
        cnt += mark_import_args(p, entry.*);
    }
    return cnt;
}

/// One importer's argument list: the C's body of `handle_importers`' loop.
fn mark_import_args(p: *Prim, entry: ConfigDefs) c_int {
    assert(entry.nm != null);
    assert(@intFromPtr(p) != 0);
    var n = entry.from;
    const open = p.nxt orelse token.die_like_c();
    if (!state.is_text(open, "(")) return 0;
    const close = open.jmp orelse return 0;
    var q: ?*Prim = open.nxt;
    while (q != null and n > 1) {
        q = next_from(q, close);
        n -= 1;
    }
    if (q == null or !state.is_type(q.?, "ident")) return 0;
    if (engine.strstr(p.txt, "scanf") != null) {
        // Only an explicit format string with a conversion can be checked.
        var format: ?*Prim = open.nxt;
        while (format != null and format.?.seq < close.seq and
            !state.is_type(format.?, "str"))
        {
            format = format.?.nxt;
        }
        if (format == null or !state.is_type(format.?, "str")) return 0;
        if (engine.strstr(format.?.txt, "%s") == null) return 0;
        return mark_str_args(format.?, close);
    }
    markit(q.?, state.external_source);
    if (state.is_text(p, "gets")) {
        state.ngets += 1;
        // no `-terse` argument was given
        if (engine.verbose != 0 or engine.no_match == 0 or engine.no_display == 0) {
            state.warnings += 1;
            _ = engine.fprintf(
                engine.stderr(),
                " %3d: %s:%d: warning: unbounded call to gets()\n",
                state.warnings,
                p.fnm,
                p.lnr,
            );
        }
    }
    return 1;
}

/// `start_args(p)`: the `(` of a call's argument list, or null.
pub fn start_args(p_in: [*c]Prim) [*c]Prim {
    assert(none == 5);
    assert(configmap.len == none);
    const p = engine.ptr(p_in) orelse return null;
    const open = p.nxt orelse token.die_like_c();
    if (!state.is_text(open, "(")) return null;
    if (open.jmp == null) return null;
    return open;
}

/// `pick_arg(p, r, n)`: the `n`-th identifier argument of the list at `p`.
pub fn pick_arg(p_in: [*c]Prim, r_in: [*c]Prim, n: c_int) [*c]Prim {
    assert(r_in != null);
    assert(none == configmap.len);
    const r = engine.ptr(r_in) orelse token.die_like_c();
    const found = pick_from(engine.ptr(p_in), r, n) orelse return null;
    return found;
}

/// `pick_arg` over optional pointers, for the walkers in this module.
fn pick_from(p_in: ?*Prim, r: *Prim, n: c_int) ?*Prim {
    assert(@intFromPtr(r) != 0);
    assert(@offsetOf(Prim, "seq") == 28);
    var p = p_in orelse return null;
    p = p.nxt orelse return null;
    while (!state.is_type(p, "ident") and p.seq < r.seq) p = p.nxt orelse return null;
    var left = n;
    while (left > 1) : (left -= 1) p = next_from(p, r) orelse return null;
    if (p.seq >= r.seq) return null;
    return p;
}

/// `cfg_ignore(s)`: is `s` a name the config says to ignore?
pub fn cfg_ignore(s: [*c]const u8) c_int {
    assert(none > 0);
    assert(configmap.len == none);
    var section: c_int = 0;
    while (section < none) : (section += 1) {
        var entry = entries(section);
        while (entry != null) : (entry = entry.*.nxt) {
            if (engine.strcmp(entry.*.nm, s) == 0) return 1;
        }
    }
    return 0;
}

/// `next_arg(p, upto)`: the identifier after the current argument.
pub fn next_arg(p_in: [*c]Prim, upto_in: [*c]const Prim) [*c]Prim {
    assert(upto_in != null);
    assert(none == configmap.len);
    const upto = engine.prim_of(upto_in) orelse token.die_like_c();
    const found = next_from(engine.ptr(p_in), upto) orelse return null;
    return found;
}

/// `next_arg` over optional pointers, for the walkers in this module.
fn next_from(p_in: ?*Prim, upto: *const Prim) ?*Prim {
    assert(@intFromPtr(upto) != 0);
    assert(@offsetOf(Prim, "seq") == 28);
    var p = p_in;
    while (p != null and state.first_byte(p.?) != ',' and p.?.seq < upto.seq) p = p.?.nxt;
    while (p != null and !state.is_type(p.?, "ident") and p.?.seq < upto.seq) p = p.?.nxt;
    if (p == null or p.?.seq >= upto.seq) return null;
    return p;
}

/// `to_ignore(s)`: a null name, or a name the IGNORE list holds.
pub fn to_ignore(s: [*c]const u8) c_int {
    assert(none == 5);
    assert(configmap.len == none);
    if (s == null) return 1;
    var entry = entries(ignore_list);
    while (entry != null) : (entry = entry.*.nxt) {
        if (engine.strcmp(entry.*.nm, s) == 0) return 1;
    }
    return 0;
}

/// `is_propagator(s)`: is `s` a configured (or predefined) copier?
pub fn is_propagator(s: [*c]const u8) c_int {
    assert(none == 5);
    assert(configmap.len == none);
    if (s == null) return 0;
    var entry = entries(propagators);
    while (entry != null) : (entry = entry.*.nxt) {
        if (engine.strcmp(s, entry.*.nm) == 0) return 1;
    }
    return 0;
}

/// The C's `from`/`into` of the last line: `sscanf` leaves them untouched
/// when a line gives fewer numbers, and the C reuses them for the next line.
const Numbers = struct { from: c_int = 0, into: c_int = 0 };

/// `taint_configs()`: read the configuration file and start the tables.
pub fn taint_configs() c_int {
    assert(none == 5);
    assert(configmap.len == none);
    const path = config_path() orelse return 0;
    const fd = engine.fopen(path, "r");
    if (fd == null) {
        _ = engine.fprintf(engine.stderr(), "taint_configs: no file '%s' found\n", path);
        return 0;
    }
    var buffer: [512]u8 = @splat(0);
    var name: [512]u8 = @splat(0);
    var option: [512]u8 = @splat(0);
    var numbers: Numbers = .{};
    var section: c_int = 0;
    while (engine.fgets(&buffer, 512, fd) != null) {
        cut_newline(&buffer);
        section = section_of(&buffer) orelse section;
        if (buffer[0] == '#') continue; // commented-out entries
        add_line(&buffer, section, &name, &option, &numbers);
    }
    _ = engine.fclose(fd);
    tbl.taint_init(); // initialize thread data structures
    if (engine.verbose != 0) show_configs(engine.stderr());
    return flag_problems();
}

/// The path `taint_configs` opens: `--cfg`'s file, else `$C_BASE`'s copy.
fn config_path() [*c]const u8 {
    assert(engine.C_BASE != null or state.Cfg != null);
    assert(configmap.len == none);
    if (state.Cfg != null) {
        if (engine.strchr(state.Cfg, '/') != null) return state.Cfg;
        const base = get_base() orelse return null;
        _ = engine.strcat(base, "/");
        _ = engine.strcat(base, state.Cfg);
        return base;
    }
    const base = get_base() orelse return null;
    _ = engine.strcat(base, "/configs/taint_cfg.txt");
    return base;
}

/// `if ((p = strchr(buf, '\n'))) *p = '\0';`
fn cut_newline(buffer: [*c]u8) void {
    assert(buffer != null);
    assert(@sizeOf(u8) == 1);
    const newline = engine.strchr(buffer, '\n') orelse return;
    newline[0] = 0;
}

/// The section a heading line selects, or null when the line has no heading.
fn section_of(buffer: [*c]const u8) ?c_int {
    assert(buffer != null);
    assert(configmap.len == none);
    for (configmap) |row| {
        if (engine.strstr(buffer, row.heading) == null) continue;
        return row.section;
    }
    return null;
}

/// One non-comment line: the C's two `sscanf` forms and `new_config`.
fn add_line(
    buffer: [*c]const u8,
    section: c_int,
    name: [*c]u8,
    option: [*c]u8,
    numbers: *Numbers,
) void {
    assert(buffer != null);
    assert(section >= 0 and section < none);
    if (section == taint_sources) {
        // format:  varname [fctname]
        const items = engine.sscanf(buffer, "%s %s", name, option);
        numbers.from = 0;
        numbers.into = 0;
        if (items < 1 or items > 2) return;
        const entry = new_config(name, section, 0, 0);
        if (items == 2) {
            const length = engine.strlen(option);
            const copy: [*c]u8 = @ptrCast(@alignCast(engine.emalloc(length + 1, 17) orelse
                @panic("find_taint: no memory for a config function")));
            _ = engine.strcpy(copy, option);
            entry.fct = copy;
        }
        return;
    }
    // format:  fctname [from] into
    const items = engine.sscanf(buffer, "%s %d %d", name, &numbers.from, &numbers.into);
    switch (items) {
        1 => {
            numbers.from = 0;
            numbers.into = 0;
        },
        2 => numbers.into = 0,
        3 => {},
        else => return,
    }
    _ = new_config(name, section, numbers.from, numbers.into);
}
