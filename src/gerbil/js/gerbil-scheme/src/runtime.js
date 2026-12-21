// Gerbil's runtime, to run compiled modules. It has no macros and no compiler: expander.js
// and compile.js add these, and index.js has them all.
//
// Nothing here or in gerbil.js touches the global scope, and every call of createGerbil
// makes a separate Gerbil.

import program from './gerbil.js';
import { createFs } from './fs.js';
import { start } from './host.js';

/**
 * Start a new Gerbil that can run compiled modules.
 * @param {object} [options]
 * @param {(text: string) => void} [options.stdout] gets the output, instead of console.log
 * @param {(text: string) => void} [options.stderr] gets the error output
 * @param {Record<string, string>} [options.env] environment variables
 * @param {object} [options.disk] node's fs, to read files that aren't in memory from it
 * @param {(path: string, forExpander: boolean) => Promise<object | undefined>}
 *   [options.library] gets a module that isn't loaded yet, such as std/iter, for load
 * @returns {Promise<{eval: (code: string) => Promise<any>,
 *                    load: (compiled: object | function) => Promise<void>,
 *                    import: (compiled: object) => Promise<object>,
 *                    fs: object}>} eval is for plain Scheme
 */
export async function createGerbil({ library, ...options } = {}) {
  const { addModule, load: run, importValues, compileFile, reloadSource, moduleInfo,
          setFetchLibrary, ...gerbil } = await start('gerbil', program, createFs, options);

  // Compiled Gerbil modules become available for import and load-module, and run on first
  // use. A function is the output of gsc and runs now.
  // A module can have imports, the other ones that it needs. Adding them doesn't wait for
  // anything, so it is done all at once: no other load sees a module half added. A module
  // only counts as loaded when it and its imports are, so a load that failed is done again.
  const loaded = new Set();
  const add = (compiled, adding) => {
    if (loaded.has(compiled) || adding.has(compiled)) return;     // in a circle of imports
    adding.add(compiled);
    for (const other of compiled.imports ?? []) add(other, adding);
    for (const [path, text] of Object.entries(compiled.files)) {
      gerbil.fs.writeFileSync(`/gerbil/lib/${path}`, text);
    }
    for (const [path, module] of Object.entries(compiled.modules)) {
      addModule(`/gerbil/lib/${path}.o1`, module);
    }
  };
  const load = async (compiled) => {
    if (typeof compiled === 'function') return run(compiled);
    const adding = new Set();
    add(compiled, adding);
    for (const module of adding) loaded.add(module);
  };

  // Run a compiled module and get the JavaScript versions of what it exports, by name
  const importModule = async (compiled) => {
    await load(compiled);
    const names = Object.keys(compiled.exports);
    const values = await importValues(compiled.id, Object.values(compiled.exports));
    return Object.fromEntries(names.map((name, i) => [name, values[i]]));
  };

  // The library is asked once for each module. Who asks while it is being fetched waits for
  // that, and a fetch that failed is tried again the next time.
  if (library) {
    const fetched = new Set();
    const fetching = new Map();
    await setFetchLibrary(async (path, forExpander) => {
      const key = `${path} ${forExpander}`;
      if (fetched.has(key)) return false;
      if (!fetching.has(key)) {
        const fetch = (async () => {
          const compiled = await library(path, forExpander);
          if (compiled) await load(compiled);
          return compiled !== undefined;
        })();
        fetching.set(key, fetch);
        fetch.then(() => fetched.add(key), () => {}).finally(() => fetching.delete(key));
      }
      return fetching.get(key);
    });
  }

  return { ...gerbil, load, import: importModule,
           compiler: { compileFile, reloadSource, moduleInfo } };       // for compile.js
}

export default createGerbil;
