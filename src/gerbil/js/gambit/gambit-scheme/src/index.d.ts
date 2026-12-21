import type { FileSystem, Options } from './host.js';
import type { CompiledModule } from './module.js';
export type { CompiledModule, FileSystem, Options };

export interface Gambit {
  /** Evaluate all the expressions in code. The result is the value of the last one. */
  eval(code: string): Promise<any>;
  /** Run a compiled module. */
  load(module: CompiledModule): Promise<void>;
  /** Compile code to the source of a JavaScript module, for `load`. */
  compile(code: string, name?: string): Promise<string>;
  /** Compile code to the output of gsc, for `toModule`. */
  compileToJs(code: string, name?: string): Promise<string>;
  fs: FileSystem;
}

/** Start a new Gambit. */
export function createGambit(options?: Options): Promise<Gambit>;
export default createGambit;
