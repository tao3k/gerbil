;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; 19 The Global Object: the variables that every module in JavaScript has
(import ./object ./builtins/define
        ./builtins/object ./builtins/array ./builtins/text ./builtins/regexp ./builtins/reflect ./builtins/date
        ./builtins/binary ./builtins/data ./builtins/global)
(export Object Function Boolean Symbol BigInt Iterator Promise (rename: ErrorClass Error) AggregateError TypeError RangeError ReferenceError
        SyntaxError URIError EvalError Array Number Math String isNaN isFinite parseInt parseFloat RegExp Date Map Set WeakMap
        WeakSet JSON Reflect Proxy ArrayBuffer DataView Int8Array Uint8Array Uint8ClampedArray Int16Array Uint16Array Int32Array
        Uint32Array BigInt64Array BigUint64Array Float16Array Float32Array Float64Array encodeURI encodeURIComponent decodeURI
        decodeURIComponent structuredClone performance TextEncoder TextDecoder console setTimeout setInterval clearTimeout
        clearInterval queueMicrotask
        NaN Infinity globalThis)

(def NaN +nan.0)
(def Infinity +inf.0)

;; It has the variables as properties, but a new property isn't a variable: those are known when a
;; module is compiled.
(def globalThis (new-object))
(defrule (def-globals name ...)
  (begin (define-own! globalThis 'name name HIDDEN) ...))
(def-globals
  Object Function Boolean Symbol BigInt Iterator Promise AggregateError TypeError RangeError ReferenceError
  SyntaxError URIError EvalError Array Number Math String isNaN isFinite parseInt parseFloat RegExp Date Map Set WeakMap
  WeakSet JSON Reflect Proxy ArrayBuffer DataView Int8Array Uint8Array Uint8ClampedArray Int16Array Uint16Array Int32Array
  Uint32Array BigInt64Array BigUint64Array Float16Array Float32Array Float64Array encodeURI encodeURIComponent decodeURI
  decodeURIComponent structuredClone performance TextEncoder TextDecoder console setTimeout setInterval clearTimeout
  clearInterval queueMicrotask)
(define-own! globalThis 'Error ErrorClass HIDDEN)
(def-constants globalThis (NaN NaN) (Infinity Infinity) (undefined (if #f #f)))
(define-own! globalThis 'globalThis globalThis HIDDEN)
