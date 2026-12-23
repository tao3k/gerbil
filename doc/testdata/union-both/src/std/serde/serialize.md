# Single-type union fixture, written as the code writes it

```scheme def
(def (BufferedWriter-write-box (writer : BufferedWriter) (v : (U :box)) (ctx : WriteContext)) => :fixnum)
```
