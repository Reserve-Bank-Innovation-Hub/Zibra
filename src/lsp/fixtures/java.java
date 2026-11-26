// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
class Demo {
    long fact(long n) {                                 // expect: assertions recursion
        return n == 0 ? 1 : n * fact(n - 1);
    }
    void spin() {                                       // expect: assertions
        while (true) {}                                 // expect: loop_bound
        for (;;) {}                                     // expect: loop_bound
    }
    byte[] exempt(int n) throws Exception {             // expect: assertions
        try { return new byte[n]; } catch (Exception e) { throw e; }
    }
    void checked(Object a) {
        assert a != null;
        assert a.hashCode() > 0;
    }
}
