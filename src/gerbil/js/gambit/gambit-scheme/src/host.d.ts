/** The file system in memory that Scheme sees. It has more of the functions of node's. */
export interface FileSystem {
  existsSync(path: string): boolean;
  readFileSync(path: string): string;
  writeFileSync(path: string, contents: string): void;
  readdirSync(path: string): string[];
  mkdirSync(path: string): void;
  rmdirSync(path: string): void;
  unlinkSync(path: string): void;
  renameSync(from: string, to: string): void;
}

export interface Options {
  /** Gets the output, instead of console.log. */
  stdout?: (text: string) => void;
  /** Gets the error output, instead of console.error. */
  stderr?: (text: string) => void;
  /** Environment variables, for getenv. */
  env?: Record<string, string>;
  /** Node's fs: Scheme can read the files there that it doesn't have in memory. */
  disk?: object;
}
