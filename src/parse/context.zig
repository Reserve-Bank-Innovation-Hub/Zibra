// SPDX-License-Identifier: Apache-2.0

//! Shared state for the hand-written inline-program parser.
//!
//! This module is the one declaration point for the parser's internal records
//! (`Block`, `Cstack`, `Var_nm`, `REX`, `Function`, `Separate`) and for the
//! process-wide state the C kept in file-scope statics. The expression node and
//! its value record are *not* declared here: they are the shared ABI records in
//! `src/pattern/abi.zig`, aliased below, so the parser, the array unit and the
//! generated units all read the same bytes.
//!
//! The C source is `reference/upstream/src/cobra_prog.y`; the token numbers are
//! the ones Bison assigned in that grammar. Keeping the numbers identical is
//! what lets `src/parse/lexer.zig` emit the same token stream the generated
//! unit emitted.

const std = @import("std");
const assert = std.debug.assert;
const abi = @import("zibra_pattern").abi;

pub const Lextok = abi.lextok;
pub const Lexptr = [*c]Lextok;
pub const Prim = abi.prim;
pub const Rtype = abi.rtype;
pub const Renum = c_uint;
pub const Named = abi.named;
pub const Bound = abi.bound;
pub const File = std.c.FILE;

/// Bison's `YYMAXDEPTH`; the recursive-descent parser bounds nesting below it.
pub const max_depth: usize = 32000;

/// `MAX_STACK` from the grammar: the recursive function-call bound.
pub const max_call_stack: usize = 512;

/// `MAXYYTEXT` from `cobra_fe.h`. The generated lexer zeroes this many bytes.
pub const max_yytext: usize = 2048;

/// The parser installs its `yyerror` here so the lexer can report an
/// unterminated string without importing the parser (which would be circular).
pub var lexer_error_hook: ?*const fn ([*:0]const u8) void = null;

pub fn report_lexer_error(msg: [*:0]const u8) void {
    assert(@intFromPtr(msg) != 0);
    if (lexer_error_hook) |hook| hook(msg);
}

/// Value tags, numbered as `enum Renum` in `cobra.h`.
pub const UNDEF: c_int = 0;
pub const VAL: c_int = 1;
pub const STR: c_int = 2;
pub const PTR: c_int = 3;
pub const STP: c_int = 4;
pub const PRCD: c_int = 5;

/// Token numbers, exactly as Bison numbered them in `cobra_prog.y`.
pub const NR: c_int = 258;
pub const STRING: c_int = 259;
pub const NAME: c_int = 260;
pub const IF: c_int = 261;
pub const IF2: c_int = 262;
pub const ELSE: c_int = 263;
pub const ELIF: c_int = 264;
pub const WHILE: c_int = 265;
pub const FOR: c_int = 266;
pub const FOREACH: c_int = 267;
pub const IN: c_int = 268;
pub const PRINT: c_int = 269;
pub const ARG: c_int = 270;
pub const SKIP: c_int = 271;
pub const GOTO: c_int = 272;
pub const BREAK: c_int = 273;
pub const CONTINUE: c_int = 274;
pub const STOP: c_int = 275;
pub const NEXT_T: c_int = 276;
pub const BEGIN: c_int = 277;
pub const END: c_int = 278;
pub const SIZE: c_int = 279;
pub const RETRIEVE: c_int = 280;
pub const FUNCTION: c_int = 281;
pub const CALL: c_int = 282;
pub const ROUND: c_int = 283;
pub const BRACKET: c_int = 284;
pub const CURLY: c_int = 285;
pub const LEN: c_int = 286;
pub const MARK: c_int = 287;
pub const SEQ: c_int = 288;
pub const LNR: c_int = 289;
pub const RANGE: c_int = 290;
pub const FNM: c_int = 291;
pub const FCT: c_int = 292;
pub const ITOSTR: c_int = 293;
pub const ATOI: c_int = 294;
pub const BOUND: c_int = 295;
pub const MBND_D: c_int = 296;
pub const MBND_R: c_int = 297;
pub const NXT: c_int = 298;
pub const PRV: c_int = 299;
pub const JMP: c_int = 300;
pub const UNSET: c_int = 301;
pub const RETURN: c_int = 302;
pub const RE_MATCH: c_int = 303;
pub const FIRST_T: c_int = 304;
pub const LAST_T: c_int = 305;
pub const TXT: c_int = 306;
pub const TYP: c_int = 307;
pub const NEWTOK: c_int = 308;
pub const SUBSTR: c_int = 309;
pub const GSUB: c_int = 310;
pub const INT: c_int = 311;
pub const FLOAT: c_int = 312;
pub const SPLIT: c_int = 313;
pub const SET_RANGES: c_int = 314;
pub const CPU: c_int = 315;
pub const N_CORE: c_int = 316;
pub const SUM: c_int = 317;
pub const STRLEN: c_int = 318;
pub const STRCMP: c_int = 319;
pub const STRSTR: c_int = 320;
pub const STRRSTR: c_int = 321;
pub const A_UNIFY: c_int = 322;
pub const LOCK: c_int = 323;
pub const UNLOCK: c_int = 324;
pub const ASSERT: c_int = 325;
pub const TERSE: c_int = 326;
pub const TRUE: c_int = 327;
pub const FALSE: c_int = 328;
pub const VERBOSE: c_int = 329;
pub const FCTS: c_int = 330;
pub const MARKS: c_int = 331;
pub const SAVE: c_int = 332;
pub const RESTORE: c_int = 333;
pub const RESET: c_int = 334;
pub const SRC_LN: c_int = 335;
pub const SRC_NM: c_int = 336;
pub const HASH: c_int = 337;
pub const HASHARRAY: c_int = 338;
pub const ADD_PATTERN: c_int = 339;
pub const DEL_PATTERN: c_int = 340;
pub const IS_PATTERN: c_int = 341;
pub const CP_PSET: c_int = 342;
pub const ADD_TOP: c_int = 343;
pub const ADD_BOT: c_int = 344;
pub const POP_TOP: c_int = 345;
pub const POP_BOT: c_int = 346;
pub const TOP: c_int = 347;
pub const BOT: c_int = 348;
pub const OBTAIN_EL: c_int = 349;
pub const RELEASE_EL: c_int = 350;
pub const UNLIST: c_int = 351;
pub const LLENGTH: c_int = 352;
pub const GLOBAL: c_int = 353;
pub const LIST2SET: c_int = 354;
pub const DISAMBIGUATE: c_int = 355;
pub const WITH: c_int = 356;
pub const OPEN: c_int = 357;
pub const CLOSE: c_int = 358;
pub const GETS: c_int = 359;
pub const PUTS: c_int = 360;
pub const UNLINK: c_int = 361;
pub const EXEC: c_int = 362;
pub const OR: c_int = 363;
pub const AND: c_int = 364;
pub const B_OR: c_int = 365;
pub const B_AND: c_int = 366;
pub const B_XOR: c_int = 367;
pub const EQ: c_int = 368;
pub const NE: c_int = 369;
pub const GT: c_int = 370;
pub const LT: c_int = 371;
pub const GE: c_int = 372;
pub const LE: c_int = 373;
pub const LSH: c_int = 374;
pub const RSH: c_int = 375;
pub const EXP: c_int = 376;
pub const UMIN: c_int = 377;
pub const INCR: c_int = 378;
pub const DECR: c_int = 379;

/// A `while` block: `struct Block` in the grammar.
pub const Block = extern struct {
    btyp: c_int,
    enter: [*c]Lextok,
    leave: [*c]Lextok,
    nxt: [*c]Block,
};

/// A function call frame: `struct Cstack` in the grammar.
pub const Cstack = extern struct {
    nm: [*c]const u8,
    formals: [*c]Lextok,
    actuals: [*c]Lextok,
    ra: [*c]Lextok,
    nxt: [*c]Cstack,
};

/// A compiled regular expression: `struct REX` in the grammar.
pub const REX = extern struct {
    rexpr: ?*anyopaque,
    s: [*c]u8,
    nxt: [*c]REX,
};

/// A named variable: `struct Var_nm` in the grammar.
pub const Var_nm = extern struct {
    rtyp: Renum,
    h2: c_ulong,
    nm: [*c]const u8,
    pm: [*c]Prim,
    s: [*c]u8,
    v: f32,
    cdepth: c_int,
    nxt: [*c]Var_nm,
};

/// A defined function: `struct Function` in `cobra.h`.
pub const Function = extern struct {
    nm: [*c]Lextok,
    formal: [*c]Lextok,
    body: [*c]Lextok,
    has_fsm: c_int,
    nxt: [*c]Function,
};

/// Thread-local parser state: `struct Separate` in `cobra.h`.
pub const Separate = extern struct {
    Verbose: c_int,
    P_debug: c_int,
    Nest: c_int,
    T_stop: c_int,
    spacer: [4096]u8,
};

/// A token range: `struct TokRange` in `cobra.h`.
pub const TokRange = extern struct {
    seq: c_int,
    param: c_int,
    from: [*c]Prim,
    upto: [*c]Prim,
};

// ---------------------------------------------------------------------------
// Process-wide parser state. These are the file-scope statics of the grammar.
//
// This module is their single definition. The evaluator half of the grammar
// (`intermediate/generated/src/cobra_prog.zig`, produced by
// `tools/patch_prog.zig`) declares the same names `extern`, so the tree the
// parser builds and the variables, labels, functions, blocks and call frames
// it registers are the ones the evaluator walks. A second copy would make the
// parser's tree invisible to `exec_prog`; the link would still succeed, so the
// `export` below is the contract, not an optimisation.
// ---------------------------------------------------------------------------

pub export var block: [*c][*c]Block = null;
pub export var b_free: [*c][*c]Block = null;

pub export var cstack: [*c][*c]Cstack = null;
pub export var c_free: [*c][*c]Cstack = null;

pub export var v_names: [*c][*c]Var_nm = null;
pub export var v_free: [*c][*c]Var_nm = null;

pub export var functions: [*c]Function = null;
pub export var none: Prim = std.mem.zeroes(Prim);
pub export var p_tree: [*c]Lextok = null;
pub export var break_out: [*c]Lextok = null;
pub export var break_nm: [*c]Lextok = null;
pub export var in_fct_def: [*c]Lextok = null;
pub export var my_tree: [*c][*c]Lextok = null;
pub export var sep: [*c]Separate = null;
pub export var lab_lst: [*c]Var_nm = null;

pub export var has_lock: [*c]c_int = null;
pub export var nest: c_int = 0;
pub export var p_lnr: c_int = 1;
pub export var p_seq: c_int = 1;
pub export var n_blocks: c_int = 0;
pub export var a_cnt: c_int = 0;
pub export var v_cnt: c_int = 0;
pub export var t_stop: [*c]c_int = null;

/// The inline-program input stream the lexer reads.
pub export var pfd: ?*File = null;

/// The parser's own lookahead token, set by the lexer.
pub var tok: c_int = 0;
pub var tok_text: [max_yytext]u8 = undefined;
pub var tok_val: c_int = 0;
pub var tok_lval: Lexptr = null;

// ---------------------------------------------------------------------------
// Exported C symbols. These are the parser-side globals the generated unit
// used to define; the evaluator and the array unit read `Cdepth` directly.
// ---------------------------------------------------------------------------

/// The per-worker call-depth array, shared with `cobra_array.c`.
pub export var Cdepth: [*c]c_int = null;
/// Bison's lookahead token, kept for ABI compatibility.
pub export var xxchar: c_int = 0;
/// Bison's debug flag, kept for ABI compatibility.
pub export var xxdebug: c_int = 0;
/// Bison's lookahead value, kept for ABI compatibility.
pub export var xxlval: Lexptr = null;
/// Bison's syntax-error counter, kept for ABI compatibility.
pub export var xxnerrs: c_int = 0;

/// Set by the error reporter and cleared by `xxparse`. The hand-written parser
/// aborts on the first syntax error, so this flag is the abort signal.
pub var parse_failed: bool = false;

pub fn set_pfd(stream: ?*File) void {
    assert(stream != null);
    pfd = stream;
}

pub fn depth() c_int {
    return nest;
}

pub fn set_depth(value: c_int) void {
    assert(value >= 0);
    nest = value;
}
