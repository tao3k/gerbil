// The plugin for vite and rollup
import { compile } from './compile.js';

/** @param {{gsc?: string}} [options] */
export default function gambit(options) {
  return {
    name: 'gambit-loader',
    async transform(source, id) {
      const file = id.split('?')[0];
      if (!file.endsWith('.scm')) return null;
      return { code: await compile(source, file, options), map: { mappings: '' } };
    }
  };
}
