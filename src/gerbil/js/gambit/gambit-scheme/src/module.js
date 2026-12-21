// Turn the output of gsc into a function that can be loaded into a running program.
//
// Compiled code refers to the registers of gambit's virtual machine and to procedures of
// its runtime. These aren't global, so the function gets them in RTS; see names.sh.

// strings, comments and names that start with _
const TOKENS = /"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|\/\/[^\n]*|(?<![\w$.])_[\w$]*/g;

// Constant lists are nested calls: _X(1,_X(2,null)), where _X is cons. Long ones are too
// deep for the parser of Firefox, so turn them into list(1,2,null).
function flattenLists(code) {
  const tokens = /"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|\/\/[^\n]*|(?<![\w$.])_X\(|[()[\]{},]/g;
  const out = [];
  const calls = [];                     // the open brackets
  let end = 0;
  let afterComma = false;               // in the arguments of a list, without a space
  for (const { 0: token, index } of code.matchAll(tokens)) {
    out.push(code.slice(end, index));
    const isTail = afterComma && index === end;
    end = index + token.length;
    afterComma = false;
    const call = calls.at(-1);
    if (token === '_X(' && isTail) {
      out[call.start] = 'list(';
      call.depth++;
      continue;
    }
    if (token === '_X(') calls.push({ start: out.length, depth: 1 });
    else if ('([{'.includes(token)) calls.push({});
    else if (token === ',') afterComma = call?.start !== undefined;
    else if (')]}'.includes(token)) {
      if (call.depth > 1) {             // the brackets of the tails close together
        call.depth--;
        continue;
      }
      calls.pop();
    }
    out.push(token);
  }
  out.push(code.slice(end));
  return out.join('');
}

export function moduleFunction(code, registers) {
  // the labels and constants of the module
  const own = new Set([...code.matchAll(/^(?:_[\w$]+\()?(_(?:bb|cst)\d+_[\w$]+) = /gm)]
                        .map((match) => match[1]));
  const runtime = new Set();
  const body = flattenLists(code).replace(TOKENS, (token) => {
    if (token[0] !== '_' || own.has(token)) return token;
    if (token.length === 2 && registers.includes(token[1])) return 'RTS.' + token;
    runtime.add(token);
    return token;
  });
  return `(RTS) => {
const { ${[...runtime].join(', ')} } = RTS.names;
var ${['_', ...own].join(', ')};
const list = (...items) => items.reduceRight((tail, item) => RTS.names._X(item, tail));
${body}
}`;
}

/** The output of gsc as an ES module, for load. */
export const toModule = (code) => `export default ${moduleFunction(code, registers)};\n`;

/** The function in the source of a module from toModule. */
export const functionSource = (module) =>
  module.replace(/^export default /, '').replace(/;\n$/, '');
