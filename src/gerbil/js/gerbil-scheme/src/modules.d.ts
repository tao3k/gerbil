/** Compiled Gerbil modules: what the JavaScript module from `compile` exports. */
export interface CompiledModules {
  files: Record<string, string>;
  modules: Record<string, (RTS: object) => void>;
  id?: string;
  exports?: Record<string, string>;
}

/** The output of gxc and gsc for a module. */
export interface CompiledCode {
  /** The interfaces and types, by path in the library. */
  files: Record<string, string>;
  /** The output of gsc, by path without extension. */
  code: Record<string, string>;
  /** The name of the module. */
  id?: string;
  /** The global variables that it exports at runtime, by name. */
  exports?: Record<string, string>;
}

/** The source of the object that `toModules` exports. */
export function modulesSource(compiled: CompiledCode): string;

/** Turn the output of gxc and gsc into the source of a JavaScript module. */
export function toModules(compiled: CompiledCode): string;
