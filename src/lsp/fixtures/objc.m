// SPDX-License-Identifier: Apache-2.0
// Each `expect:` comment lists the rules reported for its line; other lines report none.
#import <Foundation/Foundation.h>
void cfunc(void) {                          // expect: assertions
    char *p = malloc(4);                    // expect: allocation
    free(p);                                // expect: allocation
}
@implementation Box
- (void)run {                               // expect: assertions
    id o = [[NSObject alloc] init];         // expect: allocation
    id q = [Box new];                       // expect: allocation
}
- (void)checked:(id)a with:(id)b {
    NSAssert(a != nil, @"a");
    NSParameterAssert(b);
}
@end
