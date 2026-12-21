/** The plugin for vite and rollup. */
export default function gerbil(): {
  name: string;
  transform(this: any, source: string, id: string):
    Promise<{ code: string; map: { mappings: '' } } | null>;
};
