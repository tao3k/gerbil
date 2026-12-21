#lang :javascript
import * as shapes from "./interop";
import * as js from "./interop.js";
export * as again from "./interop.js";
console.log(js.total([1, 2, 3]), new js.Account("me").owner, typeof js.total, "total" in js, Object.keys(js).includes("Account"));
console.log(Object.prototype.toString.call(js), Object.isFrozen(js));
const later = await import("./interop.js"); console.log(later.total([4, 5]), later === (await import("./interop.js")));
console.log(import.meta.url.endsWith("/modules.js"), import.meta.filename.endsWith("modules.js"), typeof shapes);
import * as core from ":gerbil/core";
console.log(core["list->vector"](core.list(1, 2)).length, typeof core["hash-ref"], "iota" in core);
