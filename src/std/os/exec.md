# Process replacement

`:std/os/exec` exposes the vector forms of the POSIX exec family. A successful
call replaces the entire process, retaining its PID, and never returns. A failed
call raises `OSError` with the native errno.

## Exports

| Export | Reference |
| --- | --- |
| `execv` | [Inherited environment](#execv) |
| `execve` | [Explicit environment](#execve) |
| `execvp` | [PATH lookup](#execvp) |
| `execvpe` (Linux) | [PATH lookup with explicit environment](#execvpe) |
| `fexecve` (Linux) | [Executable descriptor](#fexecve) |
| `dup2` | [Descriptor redirection](#dup2) |

## Ownership

These are raw process operations. The caller must finish application cleanup
before replacement. All other threads disappear on success. File descriptors
without close-on-exec remain open; the operating system also preserves process
state such as the working directory and signal mask according to exec semantics.

The wrappers suspend Gambit's heartbeat timer immediately around exec. POSIX
preserves that timer while resetting its caught signal handler, which otherwise
can kill the replacement with SIGVTALRM/SIGALRM. Failed exec or FFI argument
conversion restores the previous enabled or disabled heartbeat interval.

`argv` is a list of strings **including argv[0]**. `envp` is the complete
environment as a list of `NAME=value` strings. Gambit's UTF-8 FFI converts these
lists and rejects embedded NUL. Error messages identify the executable or
descriptor, without including argument or environment contents.

```scheme
(execve "/bin/sh" '("sh" "-c" "echo hello") '("PATH=/usr/bin:/bin"))
```

## Reference

### execv

`(execv path argv)` replaces the process using the executable path and inherited
native environment. It does not search PATH.

### execve

`(execve path argv envp)` uses an explicit executable path and environment.

### execvp

`(execvp file argv)` searches the calling process's PATH when `file` has no slash,
using the inherited environment and libc's execvp behavior.

### execvpe

`(execvpe file argv envp)` supplies the new environment but searches the **calling
process's** PATH, not PATH in `envp`. Available on Linux.

### fexecve

`(fexecve fd argv envp)` executes the file referred to by an open descriptor.
Available on Linux. A close-on-exec descriptor works for binary executables;
interpreter scripts can fail because their interpreter needs the descriptor.

### dup2

`(dup2 fd target)` makes the descriptor `target` refer to the same open file as
`fd`, closing what it referred to before. The duplicate has no close-on-exec
flag, so a replacement inherits it. Gambit's ports keep using the descriptor
number, so redirecting 1 or 2 also redirects its console output.

Related helpers in `:std/os/file`: `chdir(path)` and `fchdir(fd)` change the native
process directory (unlike Gambit's thread-local `current-directory`), returning
zero or raising `OSError`. `file-accessible?(path, mode)` uses POSIX `access` with
`F_OK`, `R_OK`, `W_OK`, or `X_OK`; this checks real-ID permissions and cannot
guarantee a subsequent operation succeeds. `open-file-device` accepts
`noatime: #f` to omit Linux O_NOATIME when opening files/directories owned by
another user. The default remains true; other platforms ignore the option.
