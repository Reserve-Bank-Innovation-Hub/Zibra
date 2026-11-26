// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
class Demo {
    nint Fact(nint n) {                                  // expect: assertions explicit_integer recursion
        return n == 0 ? 1 : n * Fact(n - 1);
    }
    void Spin(object[] xs) {                             // expect: assertions
        while (true) { }                                 // expect: loop_bound
        foreach (var x in xs) { }
        lock (this) { }
        using (var r = Open()) { }
    }
    void Checked(object a) {
        Debug.Assert(a != null);
        Trace.Assert(a is string);
    }
}
