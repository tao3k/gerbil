// Gerbil's expander and core library, for a Gerbil from runtime.js

import modules from './expander-modules.js';

/**
 * Add the expander, so that eval takes Gerbil code with macros and import.
 * @param {object} gerbil from createGerbil in runtime.js
 */
export async function addExpander(gerbil) {
  await gerbil.load(modules);
  await gerbil.eval(`
    (load-module "gerbil/expander")
    (load-module "gerbil/js/six-expand")
    (gerbil/js/init#init-expander!)`);
}
