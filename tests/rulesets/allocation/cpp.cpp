// SPDX-License-Identifier: Apache-2.0
// Rule fixture: C++ heap allocation outside initialization. Each
// marked line is the first line of one C++ allocation rule's match.
#include <cstdlib>
#include <memory>
#include <vector>

struct Buffer {
    int length;
};

Buffer *make_buffer(int length)
{
    Buffer *buffer = new Buffer(); /* ruleset:match */
    buffer->length = length;
    return buffer;
}

void run()
{
    std::vector<int> values; /* ruleset:match */
    values.push_back(1); /* ruleset:match */
    auto owned = std::make_shared<Buffer>(); /* ruleset:match */
    owned->length = values.size();
    Buffer *buffer = make_buffer(2);
    delete buffer; /* ruleset:match */
    void *raw = malloc(16); /* ruleset:match */
    free(raw); /* ruleset:match */
}
