<!-- manual -->

### readtable-comment-handler readtable-comment-handler-set

```scheme def
(readtable-comment-handler readtable)
(readtable-comment-handler-set readtable handler)
```

The procedure that the reader calls for a comment. `readtable-comment-handler-set` returns a copy of the readtable with
another one.
