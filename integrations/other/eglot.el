;; SPDX-License-Identifier: Apache-2.0
;; Eglot uses one server per managed buffer; this entry chooses Zibra for review.
(with-eval-after-load 'eglot
  (add-to-list 'eglot-server-programs
               '((c-mode c++-mode c-ts-mode c++-ts-mode objc-mode zig-mode
                 zig-ts-mode ada-mode ada-ts-mode odin-mode odin-ts-mode rust-mode
                 rust-ts-mode go-mode go-ts-mode d-mode java-mode java-ts-mode
                 csharp-mode csharp-ts-mode kotlin-mode kotlin-ts-mode swift-mode js-mode
                 js-ts-mode typescript-mode typescript-ts-mode tsx-ts-mode python-mode python-ts-mode)
                 . ("zibra-lsp" "--stdio" "--mode" "human"))))
