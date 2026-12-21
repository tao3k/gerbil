import type { CompiledModule, FileSystem, Options as GambitOptions } from 'gambit-scheme';
import type { CompiledModules } from './modules.js';
export type { CompiledModule, CompiledModules, FileSystem };

export interface Options extends GambitOptions {
  /** Get a module that isn't loaded yet, for `load`. `path` is for instance std/iter. The
      Gerbil from index.js gets the standard library by default. */
  library?(path: string, forExpander: boolean): Promise<CompiledModules | undefined>;
}

export interface GerbilRuntime {
  /** Evaluate all the expressions in code. The result is the value of the last one. */
  eval(code: string): Promise<any>;
  /** Make compiled modules available for import and load-module. */
  load(compiled: CompiledModules | CompiledModule): Promise<void>;
  /** Run a compiled module and get what it exports, by name. */
  import(compiled: CompiledModules): Promise<Record<string, any>>;
  fs: FileSystem;
}

/** Start a new Gerbil that can run compiled modules. Its eval is for plain Scheme. */
export function createGerbil(options?: Options): Promise<GerbilRuntime>;
export default createGerbil;
