// What repl.ss needs from the page: the environment variables and the modules that aren't in
// repl.js. index.html adds core.js, and the standard library, in std, and the compiler, in
// compiler.js, load on first use. build.sh adds the map of the modules. The site of the docs
// has their index above the repl; see doc/doc-index.ss.

globalThis.gerbilPage = {
  env: new Map(),
  modules: undefined,                   // path -> compiled code, see gambit-scheme/src/loader.js
  loaded: new Set(),
  asked: new Set(),

  // put a module and those that it imports where the loader looks
  add(module) {
    if (this.loaded.has(module)) return;
    this.loaded.add(module);
    for (const other of module.imports ?? []) this.add(other);
    for (const [path, text] of Object.entries(module.files)) _os_fs.addFile(`/gerbil/lib/${path}`, text);
    for (const [path, code] of Object.entries(module.modules)) {
      this.modules.set(`/gerbil/lib/${path}.o1`, code);
      _os_fs.addFile(`/gerbil/lib/${path}.o1`, '');
    }
  },

  // => true if it is there now, and only the first time
  async library(path, forExpander) {
    if (/^gerbil\/compiler(\/|$)/.test(path)) {
      const { default: compiler } = await import('./compiler.js');
      if (this.loaded.has(compiler)) return false;
      this.add(compiler);
      return true;
    }
    const key = `${path} ${forExpander}`;
    if (!path.startsWith('std/') || this.asked.has(key)) return false;
    const { library } = await import('./std/index.js');
    const module = await library(path, forExpander);
    this.asked.add(key);
    if (module) this.add(module);
    return module !== undefined;
  },

  // => the docs of a binding, from its id, such as std/format/api#format, or false, and its name:
  // the best section of the module that defines it and of those above, or else of all the modules
  // that document the name. The rest are only listed. See doc/doc-index.ss for the ranks.
  async doc(id, name) {
    let docs;
    try {
      docs = await import('../doc-index.js'); // it is asked again if this fails
    } catch {
      return 'There are no docs here; see https://gerbil.drewc.ca\n';
    }
    const all = Object.hasOwn(docs.names, name) ? docs.names[name] : [];
    const home = id && /^([^[#]*)[[#]/.exec(id)?.[1];
    // an example counts only for the module itself; the closest module is first
    let found = all.filter(([module, , rank]) =>
      home && (module === home || (home.startsWith(module + '/') && rank !== 2)))
      .sort((a, b) => a[2] - b[2] || b[0].length - a[0].length);
    if (!found.length) {
      // a binding of the prelude is documented by gerbil or gambit, before a module of std
      const order = id && !home?.startsWith('std/') ? ['gerbil', 'gambit-doc'] : ['gerbil', 'std'];
      const place = ([module]) => (order.indexOf(module.split('/')[0]) + 3) % 3;
      found = all.filter(([, , rank]) => rank !== 2);
      if (!found.length) found = [...all]; // only examples
      found.sort((a, b) => (a[2] === 3) - (b[2] === 3) || place(a) - place(b) || a[2] - b[2]);
    }
    if (!found.length) return `No documentation for ${name}\n`;
    const [[path, section], ...others] = found;
    const [file, line, text] = docs.sections[section];
    const also = [...new Set(others.map(([other]) => `:${other}`))]
      .filter((other) => other !== `:${path}`);
    // the fences are only for the site
    const lines = text.split('\n').filter((line) => !/^\s*(:::|```)/.test(line));
    return `;; :${path}  (${file}:${line})\n${lines.join('\n').trimEnd()}\n` +
      (also.length ? `;; also in: ${also.join(', ')}\n` : '');
  }
};
