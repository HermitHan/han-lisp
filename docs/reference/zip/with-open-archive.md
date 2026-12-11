# `han.zip:with-open-archive`

[简体中文](with-open-archive.zh-CN.md)

*Macro*

## Syntax

```text
(han.zip:with-open-archive (archive path &rest options) &body body) → values of the body
```

## Description

Open `path` with the keyword arguments accepted by `open-archive`. Bind `archive` for the body and close it on both normal and nonlocal exit. A normal return preserves all values of the last form. Each example uses a file in the Han checkout.

## Examples

Verify all entries and retain both the count and the total length.

```lisp
(let ((path (asdf:system-relative-pathname "han" "zip/fixtures/example.zip")))
  (han.zip:with-open-archive (archive path)
    (han.zip:verify-archive archive)))
;; => values (3 33)
```

Set an inclusive per-entry limit while opening the file.

```lisp
(let ((path (asdf:system-relative-pathname "han" "zip/fixtures/example.zip")))
  (han.zip:with-open-archive (archive path :max-entry-size 30)
    (length (han.zip:read-entry archive "data/repeat.bin"))))
;; => 30
```

[`open-archive`](open-archive.md) · [`close-archive`](close-archive.md) · [`verify-archive`](verify-archive.md) · [Source](../../../zip/reader.lisp) · [Index](../README.md)
