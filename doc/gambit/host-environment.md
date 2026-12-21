<!-- manual -->

## The command line and the environment

### command-name command-args

```scheme def
(command-name)
(command-args)
```

The first element of `(command-line)`, which is the program, and the list of the others.

### script-file script-directory

```scheme def
(script-file)
(script-directory)
```

The path of the script that is running and of its directory, or `#f` if there isn't one. This is about the scripts of the
host.

### get-environment-variable get-environment-variables

```scheme def
(get-environment-variable name)
(get-environment-variables)
```

The first returns the value of an environment variable, or `#f` if there is none. The second returns all of them, as a list
of pairs of the name and the value.

```scheme
> (get-environment-variable "NO_SUCH_VARIABLE")
#f
```

### emergency-exit

```scheme def
(emergency-exit [status])
```

Ends the process at once, without what `exit` does first: it doesn't run the *after* procedures of `dynamic-wind`, and
buffered output may be lost.

## Time

### current-second current-jiffy jiffies-per-second

```scheme def
(current-second)
(current-jiffy)
(jiffies-per-second)
```

`current-second` returns the number of seconds since the beginning of 1970, as an inexact number. `current-jiffy` returns
an exact integer that counts jiffies, to measure how long something takes; `jiffies-per-second` is how many of them there
are in a second.

```scheme
> (jiffies-per-second)
1000000
```

### timeout->time

```scheme def
(timeout->time timeout)
```

Returns the time object for a timeout, which is a number of seconds from now or a time object.

```scheme
> (time? (timeout->time 10))
#t
```

## The system

### system-version system-version-string

```scheme def
(system-version)
(system-version-string)
```

The version of Gambit, as an integer and as a string. For the version of Gerbil, see
[System Information](/reference/gerbil/runtime/system-information.md).

### system-type system-type-string

```scheme def
(system-type)
(system-type-string)
```

What Gambit was built for: a list of the CPU, the vendor and the operating system, as symbols, and the same as a string.

### configure-command-string system-stamp

```scheme def
(configure-command-string)
(system-stamp)
```

The command that configured the build of Gambit, and a number that identifies that build by its date and time.
