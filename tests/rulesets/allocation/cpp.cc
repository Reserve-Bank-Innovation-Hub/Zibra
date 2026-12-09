// SPDX-License-Identifier: Apache-2.0
// Rule fixture: C++ allocation through a unique pointer and containers. Each
// marked line is the first line of one C++ allocation rule's match.
#include <memory>
#include <string>
#include <unordered_map>
#include <utility>

struct Entry {
    int key;
};

void record()
{
    auto entry = std::make_unique<Entry>(); /* ruleset:match */
    std::unordered_map<int, std::string> names; /* ruleset:match */
    names.insert({entry->key, "x"}); /* ruleset:match */
    std::shared_ptr<Entry> shared = std::move(entry); /* ruleset:match */
    std::string label = "value"; /* ruleset:match */
    label.append("y"); /* ruleset:match */
    Entry *raw = new Entry[2]; /* ruleset:match */
    delete[] raw; /* ruleset:match */
    (void)shared;
}
