# POSIX terminal utilities

Open a pseudoterminal, query or change its dimensions, and run a
procedure with terminal input in raw mode. These operations support
interactive programs that need to handle individual keystrokes.

Use a pseudoterminal to run an interactive program that expects a terminal on
standard input. Its line editing, prompts and output buffering can differ from
what you see through a pipe.

```scheme
(import :std/os/pty)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`call-with-terminal-raw-mode`](#call-with-terminal-raw-mode) | Run a procedure in raw terminal mode and restore the settings. |
| [`open-pty`](#open-pty) | Open a pseudoterminal pair. |
| [`terminal-resize!`](#terminal-resize) | Set the terminal dimensions. |
| [`terminal-size`](#terminal-size) | Read the terminal dimensions. |

## Reference

### Procedures

#### call-with-terminal-raw-mode

```scheme def
(def {R} (call-with-terminal-raw-mode (fd   : :fixnum)
                                      (proc : (Fn () R)))
  => R)
```

Saves the terminal settings, enables raw mode, and calls the zero-argument procedure.
`dynamic-wind` restores the saved settings on normal return, exceptions and continuation escape, and reapplies raw mode on
continuation reentry. The caller retains the fd and must keep it open throughout.
The caller must serialize changes when multiple clients share the same terminal.

#### open-pty

```scheme def
(def (open-pty rows: (rows :~ terminal-dimension? :- :fixnum := 24)
               columns: (columns :~ terminal-dimension? :- :fixnum := 80))
  => (Values FileDevice FileDevice))
```

Returns the master and slave as two `FileDevice` values, in that order.
The caller owns and must close both. The master is nonblocking. The slave stays
blocking for use as child standard IO. Both descriptors have close-on-exec set.
Dimensions are fixnums in 0..65535. Errors close any partially acquired resources.
The child launcher creates the session and acquires the slave as its controlling terminal. Direct reads on a Linux master may report `EIO` on hangup. The `Process` interface presents this as EOF.

#### terminal-resize!

```scheme def
(def (terminal-resize! (fd      : :fixnum)
                       (rows    :~ terminal-dimension? :- :fixnum)
                       (columns :~ terminal-dimension? :- :fixnum))
  => :void)
```

Sets the window size of the terminal referred to by `fd`. Dimensions
use the same contract as `open-pty`. OS errors propagate.

#### terminal-size

```scheme def
(def (terminal-size (fd : :fixnum))
  => (Values :fixnum :fixnum))
```

Returns the current row and column counts as two values. It raises OSError for
an invalid descriptor or a descriptor that does not refer to a terminal.
