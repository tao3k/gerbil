import type { LoaderOptions } from './index.js';

/** The plugin for vite and rollup. */
export default function gambit(options?: LoaderOptions): {
  name: string;
  transform(source: string, id: string):
    Promise<{ code: string; map: { mappings: '' } } | null>;
};
