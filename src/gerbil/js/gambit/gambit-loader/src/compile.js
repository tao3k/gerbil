// What the loaders for the bundlers have in common: compile a file to a JavaScript module
import { execFile } from 'child_process';
import fs from 'fs/promises';
import os from 'os';
import path from 'path';
import { promisify } from 'util';
import { createGambit } from 'gambit-scheme';
import { toModule } from 'gambit-scheme/module';

let gambit;                             // a promise; all the files share this compiler
let output = '';                        // the messages of the compiler

async function compileHere(source, name) {
  gambit ??= createGambit({ stdout: (text) => { output += text; },
                            stderr: (text) => { output += text; } });
  return (await gambit).compile(source, name);
}

async function compileWith(gsc, file, name) {
  const dir = await fs.mkdtemp(path.join(os.tmpdir(), 'gambit-loader-'));
  try {
    // gsc doesn't accept file names with spaces, so only the output has the name
    const js = path.join(dir, `${name}.js`);
    await promisify(execFile)(gsc, ['-target', 'js', '-c', '-o', js, file]);
    return toModule(await fs.readFile(js, 'utf8'));
  } catch (exn) {
    output += exn.stdout ?? '';         // gsc writes its errors there
    throw exn;
  } finally {
    await fs.rm(dir, { recursive: true });
  }
}

async function compileFile(source, file, { gsc }) {
  const name = path.parse(file).name.replace(/[^\w-]/g, '_');
  output = '';
  try {
    return await (gsc ? compileWith(gsc, file, name) : compileHere(source, name));
  } catch (exn) {
    throw new Error(`${file}: ${exn.message}\n${output}`.trim(), { cause: exn });
  }
}

let last = Promise.resolve();

/**
 * Compile one file after the other, so that each gets its own messages.
 * @param {string} source the contents of the file
 * @param {string} file its path
 * @param {object} [options]
 * @param {string} [options.gsc] a native gsc to use instead of the one in gambit-scheme
 * @returns {Promise<string>} the source of a module that exports a function for gambit.load
 */
export function compile(source, file, options = {}) {
  const result = last.then(() => compileFile(source, file, options));
  last = result.catch(() => {});
  return result;
}
