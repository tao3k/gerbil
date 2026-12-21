// The loader for webpack and rspack
import { compile } from './compile.js';

export default function gambitLoader(source) {
  const done = this.async();
  compile(source, this.resourcePath, this.getOptions()).then((code) => done(null, code), done);
}
