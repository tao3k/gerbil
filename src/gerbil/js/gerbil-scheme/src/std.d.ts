// A module of the standard library, such as gerbil-scheme/std/iter, for gerbil.load
declare const module: {
  imports: object[];
  files: Record<string, string>;
  modules: Record<string, Function>;
};
export default module;
