# Native I/O devices

A device associates a native descriptor with its I/O direction and
scheduling state. Use the device operations to coordinate access and close
it once its owner has finished.

When a descriptor is part of an event loop, the device connects native
readiness with the Gerbil thread waiting for input or output. Keep the device
alive for the lifetime of those operations.

```scheme
(import :std/os/device)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`OSDevice`](#osdevice) | Tracks the native device, descriptor and the directions in which the caller may use it. |
| [`DIRECTION-IN`](#direction-in) | Constant `#b01` |
| [`DIRECTION-OUT`](#direction-out) | Constant `#b10` |
| [`DIRECTION-INOUT`](#direction-inout) | Constant `#b11` |
| [`do-check-device-direction`](#do-check-device-direction) | Check the device direction before running an operation that needs a particular access mode. |
| [`do-check-device-input`](#do-check-device-input) | Run the body only after checking that the device permits input. |
| [`do-check-device-open`](#do-check-device-open) | Check that the device is still open before evaluating the operation. |
| [`do-check-device-output`](#do-check-device-output) | Run the body only after checking that the device permits output. |
| [`with-error-device-close`](#with-error-device-close) | Run the body and close the device on an error, leaving it open on success. |
| [`device-close`](#device-close) | Release the device and mark it closed for subsequent operations. |
| [`device-closed?`](#device-closed) | Check whether the device has already been closed. |
| [`device-read`](#device-read) | Read into the supplied byte range. |
| [`device-timeout`](#device-timeout) | Convert an I/O timeout into an absolute deadline for the device wait operations. |
| [`device-wait-input!`](#device-wait-input) | Wait for the device to become readable subject to the supplied timeout. |
| [`device-wait-output!`](#device-wait-output) | Wait for the device to become writable subject to the supplied timeout. |
| [`device-write`](#device-write) | Attempt to write the selected range. |

See also [Operating system interfaces](../os.md).

## Reference

### Types and templates

#### OSDevice

```scheme def
(defstruct OSDevice
  ((raw     :- :raw-device-port)
   (fd      :- :fixnum)
   (dir     :- :fixnum))
  print: (fd))
```

Tracks the native device, descriptor and the directions in which the caller may
use it.

### Constants

Pass a direction mask to select which side of a device to close.

#### DIRECTION-IN

```scheme def
(def DIRECTION-IN #b01)
(def DIRECTION-OUT #b10)
```

The device accepts reads.

#### DIRECTION-OUT

```scheme def
DIRECTION-OUT
```

The device accepts writes.

#### DIRECTION-INOUT

```scheme def
DIRECTION-INOUT
```

The device accepts both reads and writes.

### Macros

#### do-check-device-direction

```scheme def
(do-check-device-direction where dev direction expr)
(do-check-device-direction where dev direction expr rest ...)
```

Check the device direction before running an operation that needs a particular
access mode.

#### do-check-device-input

```scheme def
(do-check-device-input where dev expr rest ...)
```

Run the body only after checking that the device permits input.

#### do-check-device-open

```scheme def
(do-check-device-open where dev expr)
(do-check-device-open where dev expr rest ...)
```

Check that the device is still open before evaluating the operation.

#### do-check-device-output

```scheme def
(do-check-device-output where dev expr rest ...)
```

Run the body only after checking that the device permits output.

#### with-error-device-close

```scheme def
(with-error-device-close dev body rest ...)
```

Run the body and close the device on an error, leaving it open on success.

### Procedures

#### device-close

```scheme def
(def (device-close (dev : OSDevice) (direction : :fixnum := DIRECTION-INOUT))
  => :void)
```

Release the device and mark it closed for subsequent operations.

#### device-closed?

```scheme def
(def (device-closed? (dev : OSDevice))
  => :boolean)
```

Check whether the device has already been closed.

#### device-read

```scheme def
(def (device-read (dev          : OSDevice)
                  (output       : :u8vector)
                  (output-start : :fixnum)
                  (output-end   : :fixnum))
  => :fixnum)
```

Read into the supplied byte range. The result can indicate that the caller must
wait for input and retry.

#### device-timeout

```scheme def
(def (device-timeout (timeo : IOTimeout)))
```

Convert an I/O timeout into an absolute deadline for the device wait operations.

#### device-wait-input!

```scheme def
(def (device-wait-input! (dev : OSDevice) (timeo : IOTimeout)))
```

Wait for the device to become readable subject to the supplied timeout.

#### device-wait-output!

```scheme def
(def (device-wait-output! (dev : OSDevice) (timeo : IOTimeout)))
```

Wait for the device to become writable subject to the supplied timeout.

#### device-write

```scheme def
(def (device-write (dev         : OSDevice)
                   (input       : :u8vector)
                   (input-start : :fixnum)
                   (input-end   : :fixnum))
  => :fixnum)
```

Attempt to write the selected range. A partial write leaves the remaining bytes to
the caller.
