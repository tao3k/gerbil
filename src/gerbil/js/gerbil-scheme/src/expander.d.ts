import type { GerbilRuntime } from './runtime.js';

/** Add macros and import, so that eval takes Gerbil code. */
export function addExpander(gerbil: GerbilRuntime): Promise<void>;
