// The reader of .ssi files for the js target; see __read-interface-file in js/ast.ss.
//
// scan finds the tokens of a file. It returns the state of that read, or null if the file
// has anything else than lists, quotes, strings and plain atoms, and then the Scheme reader
// reads it. missing has the atoms that the cache hasn't seen before; kind is 1 for a symbol,
// 2 for a keyword and 0 for an atom that the Scheme reader has to read. Once all of them have
// their values, build makes the lists. Like the reader, it wraps everything in an AST; its
// arguments are examples of the objects that it makes. The atoms are cached across reads,
// and each read has a state of its own, as Scheme runs between scan and build.
(() => {
  const atoms = new Map();
  // Strings, not regex literals: module.js finds names and brackets in the code, and it
  // only knows strings. So there are no quotes in them either, only \x22 and \x27.
  const token = new RegExp("(\\s+|;.*)|([()\\x27])|(?:\\x22(?:\\\\[\\x22\\\\]|[^\\x22\\\\])*\\x22|\\|[^|\\\\]*\\||[\\w!$%&*\\/:<=>?^~\\x40+\\-.#]+)(?=[\\s)]|$)", "y");
  const symbol = new RegExp("^(?:\\|[^|]*\\||[a-zA-Z%!$&*\\/<=>?^~]|[a-zA-Z%!$&*\\/:<=>?^~][\\w!$%&*\\/:<=>?^~\\x40+\\-.#]*[^:])$");
  const keyword = new RegExp("^[a-z][a-z\\-]*:$");
  return {
    scan(bytes) {
      const text = new TextDecoder().decode(bytes);
      const found = new Set();
      const tokens = [];
      let depth = 0, quoted = false;
      token.lastIndex = 0;
      while (token.lastIndex < text.length) {
        const match = token.exec(text);
        if (match === null || match[0] === '.') return null;
        if (match[1] !== undefined) continue;
        if (match[2] === "'") quoted = true;
        else {
          // a quote needs a datum after it
          if (quoted && match[2] === ')') return null;
          quoted = false;
          if (match[2] === '(') depth++;
          else if (match[2] === ')') { if (--depth < 0) return null; }
          else if (!atoms.has(match[0])) found.add(match[0]);
        }
        tokens.push(match[0]);
      }
      if (depth !== 0 || quoted) return null;
      return { tokens, missing: [...found] };
    },
    count: (read) => read.missing.length,
    text: (read, i) => read.missing[i],
    kind: (read, i) => symbol.test(read.missing[i]) ? 1 : keyword.test(read.missing[i]) ? 2 : 0,
    name: (read, i) => read.missing[i].replace(new RegExp("^\\||[|:]$", "g"), ""),
    set(read, i, value) { atoms.set(read.missing[i], value); },
    build(read, pair, nil, ast, quote) {
      const Pair = pair.constructor, Structure = ast.constructor, type = ast.a[0];
      const list = (items) => items.reduceRight((rest, item) => new Pair(item, rest), nil);
      const wrap = (items) => new Structure([type, list(items), false]);
      const stack = [];
      let items = [], quotes = 0;
      const add = (item) => {
        for (; quotes > 0; quotes--) item = wrap([quote, item]);
        items.push(item);
      };
      for (const token of read.tokens) {
        if (token === "'") quotes++;
        else if (token === '(') { stack.push([items, quotes]); items = []; quotes = 0; }
        else if (token === ')') {
          const inner = wrap(items);
          [items, quotes] = stack.pop();
          add(inner);
        }
        else add(atoms.get(token));
      }
      return list(items);
    }
  };
})()
