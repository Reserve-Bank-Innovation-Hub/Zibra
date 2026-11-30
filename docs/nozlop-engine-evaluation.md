# Can the Zibra engine replace the nozlop engine?

Research note, 2026-11-30. The question is whether Zibra's token engine is general
enough to host nozlop's checks. The answer below comes from reading both engines
and from measured runs. It states where Zibra is a fit, where it is not, and what
a merge would cost.

## 1. Method

1. Read both engines: `nozlop/spec/architecture.md` and the engine modules `lex.zig`, `engine.zig`,
   `semantic.zig`, `bert.zig`, `rule_detectors.zig`,
   and Zibra's `src/lang/registry.zig`, `src/lex/`, `src/pattern/`, `src/eval/`.
2. Build nozlop with its pinned toolchain and run it on the same inputs as Zibra.
3. Compare the results for each rule class, and note which classes each engine can
   express at all.

The measurements in section 5 come from these commands, run from this repository:

```sh
./nozlop/zig-out/bin/nozlop --config docs/nozlop.conf <file>
C_BASE=reference/upstream/rules ./zig-out/bin/zibra -n -f <rule> <file>
```

## 2. What each engine is

### 2.1 Zibra

Zibra turns source text into a token stream and runs patterns and scripts over it.
It is a reimplementation of Cobra 5.4, and its behavior is pinned by a
differential suite that compares byte for byte with the C build.

| Property | Value |
|---|---|
| Size | 111,861 lines of Zig in `src/`, 383 files |
| Languages | 18 descriptors (`c`, `cpp`, `java`, `python`, `ada`, `rust`, `zig`, `plain`, ...) |
| Token fields | text, class, line, length, curly/round/bracket depth, sequence, mark, `range` for braces |
| Patterns | `-pe` and `-e` token patterns, compiled to a DFA |
| Rule scripts | 73 commands, including matches, prints, tracks, programs and file I/O |
| Output | text reports, JSON, SARIF, JUnit |
| Memory | one fixed arena, no allocation after initialization |
| Determinism | byte-identical output for `-N1` and `-N16` |

The `plain` descriptor treats every word as an identifier and every punctuation
mark as an operator. That makes Zibra usable on text, but only as a bag of tokens.

### 2.2 Nozlop

Nozlop reads a document, normalizes it, and runs detectors that know about
sentences, words and meanings.

| Property | Value |
|---|---|
| Size | 76,324 lines of Zig in `src/`, 383 files |
| Readers | text, Markdown, AsciiDoc, reStructuredText, HTML/XML, LaTeX, DOCX, ODT, RTF, a PDF subset |
| Document model | normalized text, original bytes, source map, packed line flags, Unicode positions |
| Word model | Unicode lower and decomposition tables, and tables for hyphenation
  and morphology |
| Sentence model | segmentation with abbreviation handling, paragraph and list structure |
| Rule model | a compile-time detector registry, 89 rules, each a Zig function over a rule context |
| Meaning layer | phrase tables, sense cases, pair cases, and a BERT encoder with embedded weights and a SIMD kernel |
| Output | findings sorted by position, with file, line, character, rule, severity and reason |

## 3. What a nozlop rule requires from its engine

A rule such as `READ-6.3` (at most 25 words in a descriptive sentence) needs
these facts:

- The sentence boundaries, from a segmenter that knows about abbreviations.
- The words in the sentence, after Unicode case folding.
- The position of each word in the original file, as line and character.
- The paragraph and list structure around the sentence.

A rule such as `READ-4.3` (list items must be parallel) needs the list tree.
`GR-3` needs pronoun reference resolution. `READ-1.1` needs a controlled
vocabulary. The semantic rules need embeddings.

## 4. Requirement matrix

| Requirement | Zibra | Verdict |
|---|---|---|
| Tokenize arbitrary prose | Yes, with `-L plain` or `-text` | Partial fit |
| Word identity after case folding | Needs a language descriptor, and there is no Unicode case table | Gap |
| Sentence boundaries | No segmenter, and no sentence token in any descriptor | Gap |
| Character offsets in the file | Tokens carry line and length, not a character column | Gap |
| Paragraph and list structure | No structure above the token | Gap |
| Morphology, hyphenation | None | Gap |
| Controlled vocabulary | None | Gap |
| Non-code input formats | None. Zibra reads source files and does not read DOCX, ODT, RTF or PDF | Gap |
| Rule authoring | A 73-command script language and a DFA pattern language | Different model |
| Arbitrary rule logic | Rules are scripts, not Zig functions. There is no plugin ABI | Gap |
| Per-rule severity and configuration | Not present | Gap |
| Embedding model | None, and no SIMD matrix kernel for model weights | Gap |
| Determinism | Yes, proven by the differential suite | Match |
| Bounded memory | Yes, a fixed arena | Match |
| Speed | A 426-file sweep takes 334 ms | Match |

## 5. Measured comparison

Input file `prose.txt`:

```text
Use the pump; stop the flow.
The checker reads the value, e.g. the limit, and then it compares the value with the stored threshold and reports a finding to the operator when the comparison fails.
```

| Rule class | Nozlop result | Zibra result |
|---|---|---|
| Semicolon (`READ-8.1`) | One error at 1:13 | One match with `pe Semi: \;` |
| Latin abbreviation (`GR-6`) | One error at 2:30 | One match with `pe Latin: e . g .` |
| Sentence longer than 25 words (`READ-6.3`) | One error at 2:1 | No rule can express it |
| Pronoun antecedent (`GR-3`) | One review candidate at 2:55 | No rule can express it |
| Approved vocabulary (`READ-1.1`) | Two review candidates | No dictionary exists |

Two practical notes come out of the runs.

- A bare `;` in a rule pattern is the statement separator, so the rule must
  escape it as `\;`. That is a syntax detail, not a limit.
- In `plain` mode the token stream keeps words, but a punctuation token can come
  out with an empty class. Rules that key on punctuation classes must key on text.

## 6. Findings

**A full replacement is not viable today.** Nozlop's engine is, in large part, the
prose model itself: sentence segmentation, Unicode tables, morphology, the rule
context API and the BERT layer. Zibra has none of those, and its parity contract
constrains the tokenizer more than it constrains nozlop's.

**A partial replacement is viable for lexical rules.** Zibra's pattern DFA and
script language express exactly the rules that work on token sequences: banned
terms, phrase patterns, punctuation bans and repeated phrases. The measured runs
confirm that semicolons and Latin abbreviations, which are two of the error
classes in this tree, are detectable with the same precision.

**The interesting overlap is source comments.** Zibra already reads source files
and already has comment tokens. A rule set over comments would let one tool check
code, code documentation and prose with one rule format.

## 7. What a merge would cost

To host nozlop's rules, Zibra would need these additions:

1. A Unicode layer: case folding, decomposition and property tables.
2. A sentence segmenter with abbreviation rules, plus paragraph and list structure
   for Markdown and the other markup readers.
3. Character offsets on tokens, and a rule context API that exposes sentences,
   words and offsets to rule code.
4. A plugin path, because nozlop's rules are Zig functions with access to a
   context object. The Zibra script language is not a substitute for that.
5. A model runtime with quantized weights if the semantic rules are to move.

Items 1 to 3 are most of `lex.zig`, `english_grammar.zig` and the tables. That is
several thousand lines of dense, test-heavy code. Item 4 is an ABI that does not
exist in either tool today.

## 8. Recommendation

Keep the two engines separate. They answer different questions:

- Zibra reads code, and its strength is structural queries over tokens.
- Nozlop reads prose, and its strength is sentence, word and meaning rules over
  documents.

If the two must converge, the cheap direction is a shared rule format for lexical
checks. Zibra would implement it for source comments, and nozlop for documents.

Moving Zibra's lexer into nozlop buys little. Moving the segmenter and the Unicode
layer into Zibra would put a prose model inside a tool whose behavior is pinned to
Cobra's tokenizer.

Neither direction is blocked by memory or speed. Both tools allocate once and run
in milliseconds. The blocker is the document model, and that model is the product.
