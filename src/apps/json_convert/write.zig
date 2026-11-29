// SPDX-License-Identifier: Apache-2.0

//! `reformat`: the two output dialects of `zibra-json_convert`.
//!
//! JUnit (`-junit`, the default) is the `testsuites` document; SARIF
//! (`-sarif`) is the 2.1.0 run with one rule and one result per report,
//! numbered from 0, or from the set name in the `-a` alternate form. The
//! trailing `",":""` after each JSON element is the C's own separator logic:
//! it looks at the *next* set and the *next* report, so the last element of the
//! last list carries no comma.
//!
//! Every string is printed with `%s` from the copied record, so the output is
//! the same bytes whether the values came from a long line or a short one.

const std = @import("std");
const assert = std.debug.assert;
const report = @import("report.zig");
const c_stdio = @import("zibra_compat").stdio;

extern fn printf(format: [*c]const u8, ...) c_int;
extern fn fprintf(stream: ?*anyopaque, format: [*c]const u8, ...) c_int;

/// The `-a` alternate SARIF wording (the C's `alternate`).
pub var alternate: c_int = 0;
/// `-base=pathname`: the `uriBaseId` value, or null.
pub var base_id: ?[*:0]const u8 = null;

/// `-junit`.
pub fn junit() void {
    assert(report.field_bytes == 512);
    assert(alternate == 0 or alternate == 1);
    _ = printf("<testsuites>\n");
    var set = report.head();
    while (set != report.none) : (set = report.set_at(set).next) {
        const named = report.set_at(set);
        _ = printf("<testsuite name=\"%s\">\n", named.nm);
        _ = printf(" <properties>\n");
        _ = printf("  <property name=\"cobra\" value=\"warning\">\n");
        _ = printf(" </properties>\n");
        var item = named.r;
        while (item != report.none) : (item = report.report_at(item).next) {
            const entry = report.report_at(item);
            _ = printf(" <testcase name=\"match\">\n");
            _ = printf(" <failure message=\"%s\">\n", entry.msg);
            _ = printf(" file=%s line=%d\n", entry.fnm, @as(c_int, entry.lnr));
            _ = printf(" </failure>\n");
            _ = printf(" </testcase>\n");
        }
        _ = printf("</testsuite>\n");
    }
    // The C closes the document with the opening tag; kept as it is.
    _ = printf("<testsuites>\n");
}

/// `-sarif`.
pub fn sarif() void {
    assert(alternate == 0 or alternate == 1);
    assert(alternate == 0 or alternate == 1);
    _ = printf("{\n");
    _ = printf("  \"version\": \"2.1.0\",\n");
    _ = printf("  \"$schema\": \"http://json.schemastore.org/sarif-2.1.0-rtm.5\",\n");
    _ = printf("  \"runs\": [\n");
    _ = printf("   {\n");
    _ = printf("    \"tool\": {\n");
    _ = printf("      \"driver\": {\n");
    _ = printf("        \"name\": \"Cobra\",\n");
    _ = printf("        \"version\": \"4.8\",\n");
    _ = printf("        \"informationUri\": \"https://github.com/nimble-code/Cobra\",\n");
    _ = printf("        \"rules\": [\n");
    sarif_rules();
    _ = printf("        ]\n");
    _ = printf("      }\n");
    _ = printf("    },\n");
    _ = printf("    \"results\": [\n");
    sarif_results();
    _ = printf("    ]\n");
    _ = printf("   }\n");
    _ = printf("  ]\n");
    _ = printf("}\n");
}

/// `sarif_rules`: one rule per (set, message) pair, skipping exact repeats.
fn sarif_rules() void {
    assert(report.field_bytes == 512);
    assert(report.head() <= 1 << 20);
    var count: c_int = 0;
    var last_name: [*:0]const u8 = "";
    var last_msg: [*:0]const u8 = "";
    var set = report.head();
    while (set != report.none) : (set = report.set_at(set).next) {
        const named = report.set_at(set);
        var item = named.r;
        while (item != report.none) : (item = report.report_at(item).next) {
            const entry = report.report_at(item);
            if (report.equal(named.nm, last_name) and report.equal(entry.msg, last_msg)) continue;
            last_name = named.nm;
            last_msg = entry.msg;
            _ = printf("            {\n");
            if (alternate != 0) {
                _ = printf("              \"id\": \"%s\",\n", named.nm);
                count += 1;
            } else {
                _ = printf("              \"id\": \"R%d\",\n", count);
                count += 1;
            }
            _ = printf("              \"fullDescription\": {\n");
            const text = if (alternate != 0) entry.msg else named.nm;
            _ = printf("                \"text\": \"%s\"\n", text);
            _ = printf("              }\n");
            const more = named.next != report.none or entry.next != report.none;
            _ = printf("            }%s\n", if (more) @as([*:0]const u8, ",") else "");
        }
    }
}

/// `sarif_results`: one result per report.
fn sarif_results() void {
    assert(alternate == 0 or alternate == 1);
    assert(report.head() <= 1 << 20);
    var count: c_int = 0;
    var last_name: [*:0]const u8 = "";
    var last_msg: [*:0]const u8 = "";
    if (alternate != 0) count -= 1;
    var set = report.head();
    while (set != report.none) : (set = report.set_at(set).next) {
        const named = report.set_at(set);
        var item = named.r;
        while (item != report.none) : (item = report.report_at(item).next) {
            const entry = report.report_at(item);
            if (alternate != 0) {
                if (!report.equal(named.nm, last_name) or !report.equal(entry.msg, last_msg)) {
                    count += 1;
                }
                last_name = named.nm;
                last_msg = entry.msg;
            }
            result(named, entry, count);
            if (alternate == 0) count += 1;
        }
    }
}

/// One SARIF result object; `count` is the C's rule counter.
fn result(named: *const report.Set, entry: *const report.Report, count: c_int) void {
    assert(@intFromPtr(entry) != 0);
    assert(@intFromPtr(named) != 0);
    _ = printf("        {\n");
    if (alternate != 0) {
        _ = printf("          \"ruleId\": \"%s\",\n", named.nm);
    } else {
        _ = printf("          \"ruleId\": \"R%d\",\n", count);
    }
    _ = printf("          \"ruleIndex\": %d,\n", count);
    _ = printf("          \"level\": \"warning\",\n");
    _ = printf("          \"message\": {\n");
    const text = if (alternate != 0) entry.msg else named.nm;
    _ = printf("            \"text\": \"%s\"\n", text);
    _ = printf("          },\n");
    _ = printf("          \"locations\": [\n");
    _ = printf("            {\n");
    _ = printf("              \"physicalLocation\": {\n");
    _ = printf("                \"artifactLocation\": {\n");
    _ = printf("                  \"uri\": \"%s\"\n", entry.fnm);
    if (base_id) |base| _ = printf("                  \"uriBaseId\": \"%s\",\n", base);
    _ = printf("                },\n");
    _ = printf("                \"region\": {\n");
    _ = printf("                  \"startLine\": %d", @as(c_int, entry.lnr));
    region_end(entry);
    _ = printf("                }\n");
    _ = printf("              }\n");
    _ = printf("            }\n");
    _ = printf("          ]\n");
    const more = named.next != report.none or entry.next != report.none;
    _ = printf("        }%s\n", if (more) @as([*:0]const u8, ",") else "");
}

/// The `endLine` of a `lines a..b` message, when it starts at `startLine`.
fn region_end(entry: *const report.Report) void {
    assert(@intFromPtr(entry) != 0);
    assert(entry.lnr >= 0);
    const text = std.mem.span(entry.msg);
    if (!std.mem.startsWith(u8, text, "lines ")) {
        _ = printf("\n");
        return;
    }
    const range = parse_range(text) orelse {
        _ = printf("\n");
        return;
    };
    if (range[0] == entry.lnr and range[1] > range[0]) {
        _ = printf(",\n                  \"endLine\": %d\n", @as(c_int, range[1]));
    } else {
        _ = printf("\n");
    }
}

/// `sscanf(text, "lines %d..%d", &x, &y) == 2`.
fn parse_range(text: []const u8) ?[2]c_int {
    assert(text.len >= 6);
    assert(std.mem.startsWith(u8, text, "lines "));
    var at: usize = 6;
    const first = parse_int(text, &at) orelse return null;
    if (at + 2 > text.len or !std.mem.eql(u8, text[at .. at + 2], "..")) return null;
    at += 2;
    const second = parse_int(text, &at) orelse return null;
    return .{ first, second };
}

/// One `%d`: optional sign and digits starting at `*at`, spaces skipped first.
fn parse_int(text: []const u8, at: *usize) ?c_int {
    assert(at.* <= text.len);
    assert(@sizeOf(c_int) == 4);
    var scan = at.*;
    while (scan < text.len and (text[scan] == ' ' or text[scan] == '\t')) scan += 1;
    var negative = false;
    if (scan < text.len and (text[scan] == '-' or text[scan] == '+')) {
        negative = text[scan] == '-';
        scan += 1;
    }
    const start = scan;
    var value: i64 = 0;
    while (scan < text.len and text[scan] >= '0' and text[scan] <= '9') : (scan += 1) {
        value = value * 10 + (text[scan] - '0');
        if (value > 1 << 30) return null;
    }
    if (scan == start) return null;
    at.* = scan;
    return @intCast(if (negative) -value else value);
}
