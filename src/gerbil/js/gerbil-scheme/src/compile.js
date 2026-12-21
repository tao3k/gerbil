// The compiler. Gerbil's own, in compiler-modules.js, turns Gerbil into Scheme, and the one
// in gambit-scheme turns that into JavaScript.

import { createGambit } from 'gambit-scheme';
import compilerModules from './compiler-modules.js';
import { toModules } from './modules.js';

const OUTPUT = '/compile/lib/';

// the paths of the files in a directory and the directories in it, relative to it
function listFiles(fs, dir, prefix = '') {
  return fs.readdirSync(dir + prefix).flatMap((name) => {
    const path = prefix + name;
    return fs.statSync(dir + path).isDirectory() ? listFiles(fs, dir, path + '/') : [path];
  });
}

// the directory of the gerbil.pkg for a file
function packageRoot(fs, file) {
  for (let dir = file; dir !== '';) {
    dir = dir.slice(0, dir.lastIndexOf('/'));
    if (fs.existsSync(`${dir}/gerbil.pkg`)) return dir || '/';
  }
  return false;
}

// The expander remembers the files that it has read. This makes it read them again when
// they, or files that they import, are different.
function trackSources({ fs, reloadSource }) {
  const sources = new Map();            // path -> { text, version, imports: path -> version }

  // returns the version of the file in the expander
  async function refresh(path, done = new Map()) {
    const source = sources.get(path);
    if (!source) return 0;
    if (done.has(path)) return done.get(path);
    const text = fs.readFileSync(path);
    let changed = text !== source.text;
    for (const [path, version] of source.imports) {
      if (await refresh(path, done) !== version) changed = true;
    }
    if (changed) {
      await reloadSource(path);
      source.text = text;
      source.version++;
      for (const path of source.imports.keys()) {
        source.imports.set(path, sources.get(path).version);
      }
    }
    done.set(path, source.version);
    return source.version;
  }

  function record(files) {              // from moduleInfo
    for (const [path] of files) {
      if (!sources.has(path)) sources.set(path, { text: fs.readFileSync(path), version: 1 });
    }
    for (const [path, , ...imports] of files) {
      sources.get(path).imports =
        new Map(imports.map((path) => [path, sources.get(path).version]));
    }
  }
  return { refresh, record };
}

/** Add compile and compileFile to a Gerbil from runtime.js that has the expander. */
export async function createCompiler({ fs, load, compiler }) {
  const { compileFile: compileToScheme, reloadSource, moduleInfo } = compiler;
  const [gambit] = await Promise.all([createGambit(), load(compilerModules)]);
  const { refresh, record } = trackSources({ fs, reloadSource });

  async function compileNow(file, { optimize = true } = {}) {
    const files = {};
    const scheme = {};
    await refresh(file);
    try {
      await compileToScheme(file, packageRoot(fs, file), OUTPUT, optimize);
    } finally {
      // also after an error, as the next call must not see these
      for (const path of fs.existsSync(OUTPUT) ? listFiles(fs, OUTPUT) : []) {
        const text = fs.readFileSync(OUTPUT + path);
        fs.unlinkSync(OUTPUT + path);
        if (path.startsWith('static/')) continue;
        if (path.endsWith('.scm')) scheme[path.slice(0, -'.scm'.length)] = text;
        else files[path] = text;
      }
    }
    const [exports, sources] = await moduleInfo(file);
    record(sources);
    const code = {};
    for (const [path, text] of Object.entries(scheme)) {
      code[path] = await gambit.compileToJs(text, path.replaceAll('/', '__'));
    }
    return {
      files, code, scheme, exports: Object.fromEntries(exports),
      id: sources.find(([path]) => path === file)[1],
      sources: Object.fromEntries(sources.map(([path, id]) => [path, id]))
    };
  }

  // the compiler isn't reentrant, so compile one module after the other
  let last = Promise.resolve();
  const compileFile = (file, options) => {
    const result = last.then(() => compileNow(file, options));
    last = result.catch(() => {});
    return result;
  };

  let count = 0;
  const compile = async (code, name = 'module', options) => {
    const file = `/compile/${count++}/${name}.ss`;
    fs.writeFileSync(file, code);
    return toModules(await compileFile(file, options));
  };
  return { compile, compileFile };
}
