// Compiled Gerbil modules, as compile returns them and gerbil.load accepts them: a
// JavaScript module that exports
//   files: the interfaces for the expander and the types for the optimizer, by path
//   modules: the functions with the code, by path without extension
// and from compile also
//   id: the name of the module
//   exports: the global variables that it exports at runtime, by name
// The paths are relative to the library, so the code of :gerbil/compiler/base is
// gerbil/compiler/base~0, and its interface is gerbil/compiler/base.ssi.

import { functionSource, toModule } from 'gambit-scheme/module';

/**
 * @param {object} compiled
 * @param {Record<string, string>} compiled.files
 * @param {Record<string, string>} compiled.code the output of gsc, by path
 * @param {string} [compiled.id]
 * @param {Record<string, string>} [compiled.exports]
 * @returns {string} the source of the object that the JavaScript module exports
 */
export function modulesSource({ files, code, id, exports }) {
  const functions = Object.entries(code).map(([path, js]) =>
    `${JSON.stringify(path)}: ${functionSource(toModule(js))}`);
  return `{
id: ${JSON.stringify(id)},
exports: ${JSON.stringify(exports)},
files: ${JSON.stringify(files, null, 1)},
modules: {
${functions.join(',\n')}
}
}`;
}

/** The source of the JavaScript module. */
export const toModules = (compiled) => `export default ${modulesSource(compiled)};\n`;
