# `han.digest:crc32-file`

[English](crc32-file.md)

*函数*

## 语法

```text
(han.digest:crc32-file path) → checksum
```

## 说明

以二进制方式分块读取 `path` 指定的文件，计算 CRC-32/ISO-HDLC。退出时关闭文件，文件访问错误向调用者传递。结果是 32 位无符号整数。只有在文件中读写这个字段时才需要处理字节序。

## 示例

核对保存了回车和换行两个字节的文件。

```lisp
(uiop:with-temporary-file (:pathname path :stream out
                           :element-type '(unsigned-byte 8))
  (write-sequence (han.digest:hex-to-octets "0d0a") out)
  :close-stream
  (han.digest:crc32-file path))
;; => #x14A285AC
```

与写入前计算的校验值比较，确认文件内容。

```lisp
(let* ((bytes (han.digest:hex-to-octets "000102ff"))
       (expected (han.digest:crc32-octets bytes)))
  (uiop:with-temporary-file (:pathname path :stream out
                             :element-type '(unsigned-byte 8))
    (write-sequence bytes out)
    :close-stream
    (= expected (han.digest:crc32-file path))))
;; => T
```

[`crc32-stream`](crc32-stream.zh-CN.md) · [`crc32-octets`](crc32-octets.zh-CN.md) · [`sha256-file`](sha256-file.zh-CN.md) · [源码](../../../digest/core.lisp) · [索引](../README.zh-CN.md)
