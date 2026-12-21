// Minify a program or modules from toModule. It also keeps other minifiers working.
import { minify as swcMinify } from '@swc/core';

// Bundlers minify again, and the default of webpack, terser, needs time that is quadratic
// in the number of variables of a function to rename them. These programs have up to 100000,
// so it never finishes. It doesn't rename variables that an eval can see. This one is never
// called, and in strict code it doesn't make the rest slower.
const SCOPE = '_=>eval(_)';
const MARKER = '"__scope_"';            // replaced by SCOPE in the result

export async function minify(source) {
  const marked = source
    .replace(/^RTS\.modules = /m, `RTS.scope = ${MARKER};\n$&`)         // a program
    .replace(/\(RTS\) => \{$/gm, `$& RTS.scope = ${MARKER};`);          // modules
  // joining statements makes expressions so deep that esbuild runs out of memory
  const { code } = await swcMinify(marked, { module: true, mangle: true,
                                             compress: { sequences: false } });
  const count = (text) => text.split(MARKER).length - 1;
  if (count(marked) === 0 || count(code) !== count(marked)) {
    throw new Error(`minify: ${count(code)} of ${count(marked)} scopes`);
  }
  return code.replaceAll(MARKER, () => SCOPE);
}
