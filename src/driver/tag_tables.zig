// SPDX-License-Identifier: Apache-2.0

//! The three HTML tag-name tables `cobra_prep.c` keeps for `-html`.
//!
//! The tables are the driver's own data: `istagname` stops scanning as soon as
//! an entry sorts after the candidate, `is_selfclosing` and `is_nesting` test
//! membership, so the order and the exact spellings are part of the behaviour.
//! The generated copy of the translated unit declares them `extern`
//! (`tools/patch_prep.zig` proves the two files agree), and `html.zig` reads
//! this storage.
//!
//! Layout: each `@as([*c]u8, @constCast(...))` entry is the generated unit's
//! spelling, kept so the build-time comparison with the copy is a plain text
//! comparison. Every table ends in a null entry, the C's terminator.

const std = @import("std");
const assert = std.debug.assert;

/// `Tname`: every tag name the C recognises, sorted by first letter and
/// terminated by null. `<!DOCTYPE` and `<!--` are handled separately.
pub export var Tname: [126][*c]u8 = [126][*c]u8{
    @as([*c]u8, @constCast("a")),          @as([*c]u8, @constCast("abbr")),
    @as([*c]u8, @constCast("acronym")),    @as([*c]u8, @constCast("address")),
    @as([*c]u8, @constCast("applet")),     @as([*c]u8, @constCast("area")),
    @as([*c]u8, @constCast("article")),    @as([*c]u8, @constCast("aside")),
    @as([*c]u8, @constCast("audio")),      @as([*c]u8, @constCast("b")),
    @as([*c]u8, @constCast("base")),       @as([*c]u8, @constCast("basefont")),
    @as([*c]u8, @constCast("bdi")),        @as([*c]u8, @constCast("bdo")),
    @as([*c]u8, @constCast("big")),        @as([*c]u8, @constCast("blockquote")),
    @as([*c]u8, @constCast("body")),       @as([*c]u8, @constCast("br")),
    @as([*c]u8, @constCast("button")),     @as([*c]u8, @constCast("canvas")),
    @as([*c]u8, @constCast("caption")),    @as([*c]u8, @constCast("center")),
    @as([*c]u8, @constCast("cite")),       @as([*c]u8, @constCast("code")),
    @as([*c]u8, @constCast("col")),        @as([*c]u8, @constCast("colgroup")),
    @as([*c]u8, @constCast("data")),       @as([*c]u8, @constCast("datalist")),
    @as([*c]u8, @constCast("dd")),         @as([*c]u8, @constCast("del")),
    @as([*c]u8, @constCast("details")),    @as([*c]u8, @constCast("dfn")),
    @as([*c]u8, @constCast("dialog")),     @as([*c]u8, @constCast("dir")),
    @as([*c]u8, @constCast("div")),        @as([*c]u8, @constCast("dl")),
    @as([*c]u8, @constCast("dt")),         @as([*c]u8, @constCast("em")),
    @as([*c]u8, @constCast("embed")),      @as([*c]u8, @constCast("fieldset")),
    @as([*c]u8, @constCast("figcaption")), @as([*c]u8, @constCast("figure")),
    @as([*c]u8, @constCast("font")),       @as([*c]u8, @constCast("footer")),
    @as([*c]u8, @constCast("form")),       @as([*c]u8, @constCast("frame")),
    @as([*c]u8, @constCast("frameset")),   @as([*c]u8, @constCast("h1")),
    @as([*c]u8, @constCast("h2")),         @as([*c]u8, @constCast("h3")),
    @as([*c]u8, @constCast("h4")),         @as([*c]u8, @constCast("h5")),
    @as([*c]u8, @constCast("h6")),         @as([*c]u8, @constCast("head")),
    @as([*c]u8, @constCast("header")),     @as([*c]u8, @constCast("hgroup")),
    @as([*c]u8, @constCast("hr")),         @as([*c]u8, @constCast("html")),
    @as([*c]u8, @constCast("i")),          @as([*c]u8, @constCast("iframe")),
    @as([*c]u8, @constCast("img")),        @as([*c]u8, @constCast("input")),
    @as([*c]u8, @constCast("ins")),        @as([*c]u8, @constCast("kbd")),
    @as([*c]u8, @constCast("label")),      @as([*c]u8, @constCast("legend")),
    @as([*c]u8, @constCast("li")),         @as([*c]u8, @constCast("link")),
    @as([*c]u8, @constCast("main")),       @as([*c]u8, @constCast("map")),
    @as([*c]u8, @constCast("mark")),       @as([*c]u8, @constCast("menu")),
    @as([*c]u8, @constCast("meta")),       @as([*c]u8, @constCast("meter")),
    @as([*c]u8, @constCast("nav")),        @as([*c]u8, @constCast("noframes")),
    @as([*c]u8, @constCast("noscript")),   @as([*c]u8, @constCast("object")),
    @as([*c]u8, @constCast("ol")),         @as([*c]u8, @constCast("optgroup")),
    @as([*c]u8, @constCast("option")),     @as([*c]u8, @constCast("output")),
    @as([*c]u8, @constCast("p")),          @as([*c]u8, @constCast("param")),
    @as([*c]u8, @constCast("picture")),    @as([*c]u8, @constCast("pre")),
    @as([*c]u8, @constCast("progress")),   @as([*c]u8, @constCast("q")),
    @as([*c]u8, @constCast("rp")),         @as([*c]u8, @constCast("rt")),
    @as([*c]u8, @constCast("ruby")),       @as([*c]u8, @constCast("s")),
    @as([*c]u8, @constCast("samp")),       @as([*c]u8, @constCast("script")),
    @as([*c]u8, @constCast("search")),     @as([*c]u8, @constCast("section")),
    @as([*c]u8, @constCast("select")),     @as([*c]u8, @constCast("small")),
    @as([*c]u8, @constCast("source")),     @as([*c]u8, @constCast("span")),
    @as([*c]u8, @constCast("strike")),     @as([*c]u8, @constCast("strong")),
    @as([*c]u8, @constCast("style")),      @as([*c]u8, @constCast("sub")),
    @as([*c]u8, @constCast("summary")),    @as([*c]u8, @constCast("sup")),
    @as([*c]u8, @constCast("svg")),        @as([*c]u8, @constCast("table")),
    @as([*c]u8, @constCast("tbody")),      @as([*c]u8, @constCast("td")),
    @as([*c]u8, @constCast("template")),   @as([*c]u8, @constCast("textarea")),
    @as([*c]u8, @constCast("tfoot")),      @as([*c]u8, @constCast("th")),
    @as([*c]u8, @constCast("thead")),      @as([*c]u8, @constCast("time")),
    @as([*c]u8, @constCast("title")),      @as([*c]u8, @constCast("tr")),
    @as([*c]u8, @constCast("track")),      @as([*c]u8, @constCast("tt")),
    @as([*c]u8, @constCast("u")),          @as([*c]u8, @constCast("ul")),
    @as([*c]u8, @constCast("var")),        @as([*c]u8, @constCast("video")),
    @as([*c]u8, @constCast("wbr")),        null,
};

/// `Selfclosing`: tags that never take a closing tag.
pub export var Selfclosing: [13][*c]u8 = [13][*c]u8{
    @as([*c]u8, @constCast("area")),  @as([*c]u8, @constCast("br")),
    @as([*c]u8, @constCast("col")),   @as([*c]u8, @constCast("embed")),
    @as([*c]u8, @constCast("hr")),    @as([*c]u8, @constCast("img")),
    @as([*c]u8, @constCast("input")), @as([*c]u8, @constCast("link")),
    @as([*c]u8, @constCast("meta")),  @as([*c]u8, @constCast("source")),
    @as([*c]u8, @constCast("track")), @as([*c]u8, @constCast("wbr")),
    null,
};

/// `NestingTags`: tags whose close tag pairs with the innermost opener.
pub export var NestingTags: [14][*c]u8 = [14][*c]u8{
    @as([*c]u8, @constCast("b")),     @as([*c]u8, @constCast("cite")),
    @as([*c]u8, @constCast("dfn")),   @as([*c]u8, @constCast("em")),
    @as([*c]u8, @constCast("font")),  @as([*c]u8, @constCast("i")),
    @as([*c]u8, @constCast("mark")),  @as([*c]u8, @constCast("ol")),
    @as([*c]u8, @constCast("small")), @as([*c]u8, @constCast("strong")),
    @as([*c]u8, @constCast("table")), @as([*c]u8, @constCast("tt")),
    @as([*c]u8, @constCast("ul")),    null,
};

comptime {
    // The C sizes: 125 + 1, 12 + 1 and 13 + 1 entries, each ending in null.
    assert(Tname.len == 126);
    assert(Selfclosing.len == 13);
    assert(NestingTags.len == 14);
    assert(@sizeOf([126][*c]u8) == 126 * @sizeOf(usize));
    assert(@alignOf([13][*c]u8) == @alignOf(usize));
}
