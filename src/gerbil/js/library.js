// What repl.ss needs from the page: the environment variables and the modules that aren't in
// repl.js. index.html adds core.js, and the standard library, in std, and the compiler, in
// compiler.js, load on first use. build.sh adds the map of the modules.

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
  }
};
