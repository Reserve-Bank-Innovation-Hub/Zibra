extern "c" fn printf([*:0]const u8, ...) c_int;
extern fn probe(c_int) callconv(.{ .x86_64_win = .{} }) c_longlong;
fn actual(value: c_int) callconv(.{ .x86_64_win = .{} }) c_int { return value + 91; }
fn consumeInts(count: c_int, ap: [*]const u8) callconv(.{ .x86_64_win = .{} }) c_longlong {
  const values: [*]align(1) const c_longlong = @ptrCast(ap);
  var sum: c_longlong=0; for(0..@intCast(count)) |i| sum+=values[i]; return sum;
}
fn consumeDoubles(count: c_int, ap: [*]const u8) callconv(.{ .x86_64_win = .{} }) f64 {
  const values: [*]align(1) const f64 = @ptrCast(ap);
  var sum: f64=0; for(0..@intCast(count)) |i| sum+=values[i]; return sum;
}
comptime {
  @export(&actual, .{ .name = "actual_windows_symbol" });
  @export(&consumeInts, .{ .name = "consume_ints" });
  @export(&consumeDoubles, .{ .name = "consume_doubles" });
}
pub export fn main(argc: c_int, argv: [*][*:0]u8) c_int {
  if (argc == 2) return @intCast(probe(argv[1][0]-'0'));
  for (0..6) |mode| { _ = printf("%lld\n",probe(@intCast(mode))); }
  return 0;
}