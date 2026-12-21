export interface LoaderOptions {
  /** The path of a native gsc to use, instead of the compiler in gambit-scheme. */
  gsc?: string;
}

/** The loader for webpack and rspack. */
export default function gambitLoader(this: any, source: string): void;
