# Test harness

The harness organizes cases into suites, runs them under a test
configuration and records results. Use the unit test forms to express checks
inside a case.

A test runner can choose suites and execution settings separately from the
definitions of the tests. This is the layer to use when collecting cases from
several modules into one run.

```scheme
(import :std/test/base)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [`TestCase`](#testcase) | Groups checks performed as one named test and retains their results. |
| [`TestConfig`](#testconfig) | Controls the harness's reporting and output capture behavior. |
| [`TestError`](#testerror) | Record the cause of a failed test or check. |
| [`TestHarness`](#testharness) | Collects the test modules to run together under a single configuration. |
| [`TestModule`](#testmodule) | Groups the suites supplied by a test module. |
| [`TestObject`](#testobject) | Provides the shared name, child tests, results and lifecycle procedures of a test node. |
| [`TestResult`](#testresult) | Associates an outcome with the context in which the test ran. |
| [`TestResultError`](#testresulterror) | Records a single exception or failed check along with its test context. |
| [`TestResultErrors`](#testresulterrors) | Collects failures from child tests so the caller can inspect each one. |
| [`TestSuite`](#testsuite) | Groups related test cases under one description. |
| [`VERBOSITY-QUIET`](#verbosity-quiet) | Constant `0` |
| [`VERBOSITY-ERROR`](#verbosity-error) | Constant `1` |
| [`VERBOSITY-HARNESS`](#verbosity-harness) | Constant `2` |
| [`VERBOSITY-MODULE`](#verbosity-module) | Constant `3` |
| [`VERBOSITY-SUITE`](#verbosity-suite) | Constant `4` |
| [`VERBOSITY-CASE`](#verbosity-case) | Constant `5` |
| [`VERBOSITY-CHECK`](#verbosity-check) | Constant `6` |
| [`VERBOSITY-CHATTY`](#verbosity-chatty) | Constant `7` |
| [`do-subtest!`](#do-subtest) | Run a child test and associate its result with the enclosing test. |
| [`do-test!`](#do-test) | Run a test inside its dynamic context and collect its outcome. |
| [`notice`](#notice) | Emit a report when the configured verbosity permits the requested level. |
| [`raise-test-error`](#raise-test-error) | Signal a `TestError` with the operation, message and additional diagnostic values. |
| [`current-test-case`](#current-test-case) | Dynamic binding for the case whose checks are currently running. |
| [`current-test-config`](#current-test-config) | Dynamic configuration used by the current test run. |
| [`current-test-exit`](#current-test-exit) | Dynamic exit procedure that receives the result when a test terminates early. |
| [`current-test-harness`](#current-test-harness) | Dynamic binding for the harness running the current tests. |
| [`current-test-module`](#current-test-module) | Dynamic binding for the module whose suites are running. |
| [`current-test-object`](#current-test-object) | Return the innermost active test object or `#f` outside a test run. |
| [`current-test-suite`](#current-test-suite) | Dynamic binding for the suite that receives newly registered test cases. |
| [`current-test-verbosity`](#current-test-verbosity) | Read the configured verbosity, defaulting to error reporting outside a configured run. |
| [`display-context`](#display-context) | Print the test context, optionally flushing the output. |
| [`display-test-error`](#display-test-error) | Render the details of a test failure for the current report. |
| [`notice-error`](#notice-error) | Report an exception together with the test context that produced it. |
| [`notice-info`](#notice-info) | Report test progress at the supplied verbosity level. |
| [`test-case!`](#test-case) | Run one case and collect the outcomes of its checks. |
| [`test-case-add!`](#test-case-add) | Append the case to the current suite's sequence of subtests. |
| [`test-check!`](#test-check) | Run the check and record its result on the innermost active test object. |
| [`test-do-check!`](#test-do-check) | Run the check thunk and return a result that carries the description and failure context. |
| [`test-exit!`](#test-exit) | Pass a result to the active test exit procedure. |
| [`test-harness!`](#test-harness-mutator) | Run the modules registered with the harness and combine their results. |
| [`test-module!`](#test-module) | Run the suites belonging to one module and collect their results. |
| [`test-result-error`](#test-result-error) | Construct a failure result for a single exception in the supplied context. |
| [`test-result-error?`](#test-result-error-p) | Test whether the result reports an error, including an aggregate of child failures. |
| [`test-result-errors`](#test-result-errors) | Construct a result containing the given list of failures. |
| [`test-result-ok`](#test-result-ok) | Construct a successful result for the given test context. |
| [`test-result-ok?`](#test-result-ok-p) | Test whether the result indicates success. |
| [`test-run!`](#test-run) | Run the harness with its configured output capture and return the overall result. |
| [`test-suite!`](#test-suite) | Run the cases registered in a suite and combine their outcomes. |
| [`test-summarize-results`](#test-summarize-results) | Retain the failing child results in a single report or return success if there were none. |

See also [The Standard Testing Library](../test.md).

## Reference

### Types and templates

#### TestCase

```scheme def
(defstruct (TestCase TestObject)
  ((main : :procedure))
  constructor: :init!
  transparent: #t
  final: #t)
```

Groups checks performed as one named test and retains their results.

#### TestConfig

```scheme def
(defclass TestConfig
  ((verbosity       : :fixnum)
   (capture-output? : :boolean))
  transparent: #t
  final: #t)
```

Controls the harness's reporting and output capture behavior.

#### TestError

```scheme def
(deferror-class TestError ())
```

Carries the reason a check or test operation failed so the harness can report it
with the active test context.

#### TestHarness

```scheme def
(defstruct (TestHarness TestObject)
  ((config  : TestConfig)
   (stdout  : :string)
   (stderr  : :string))
  constructor: :init!
  transparent: #t
  final: #t)
```

Collects the test modules to run together under a single configuration.

#### TestModule

```scheme def
(defstruct (TestModule TestObject) ()
  transparent: #t
  final: #t)
```

Groups the suites supplied by a test module.

#### TestObject

```scheme def
(defstruct TestObject
  ((info     : :string)
   (subtests : List)
   (results  : List)
   (init!    : :procedure)
   (finish!  : :procedure))
  transparent: #t)
```

Provides the shared name, child tests, results and lifecycle procedures of a test
node.

#### TestResult

```scheme def
(defstruct TestResult
  ((context : :t)
   (result  : :symbol))
  transparent: #t)
```

Associates an outcome with the context in which the test ran.

#### TestResultError

```scheme def
(defstruct (TestResultError TestResult)
  ((exn     : :t))
  transparent: #t
  final: #t)
```

Records a single exception or failed check along with its test context.

#### TestResultErrors

```scheme def
(defstruct (TestResultErrors TestResult)
  ((errors : List))
  transparent: #t
  final: #t)
```

Collects failures from child tests so the caller can inspect each one.

#### TestSuite

```scheme def
(defstruct (TestSuite TestObject) ()
  constructor: :init!
  transparent: #t
  final: #t)
```

Groups related test cases under one description.

### Constants

Each step adds detail to the preceding level of test output.

#### VERBOSITY-QUIET

```scheme def
(def VERBOSITY-QUIET 0)
```

Suppress routine test progress output.

#### VERBOSITY-ERROR

```scheme def
(def VERBOSITY-ERROR 1)
```

Report test errors.

#### VERBOSITY-HARNESS

```scheme def
(def VERBOSITY-HARNESS 2)
```

Include the start and outcome of each test harness.

#### VERBOSITY-MODULE

```scheme def
(def VERBOSITY-MODULE 3)
```

Include the module being tested.

#### VERBOSITY-SUITE

```scheme def
(def VERBOSITY-SUITE 4)
```

Show progress through individual test suites.

#### VERBOSITY-CASE

```scheme def
(def VERBOSITY-CASE 5)
```

Show progress through individual test cases.

#### VERBOSITY-CHECK

```scheme def
(def VERBOSITY-CHECK 6)
```

Include individual checks in the output.

#### VERBOSITY-CHATTY

```scheme def
(def VERBOSITY-CHATTY 7)
```

Request the most detailed test output.

### Macros

#### do-subtest!

```scheme def
(do-subtest! test CONTEXT param run-it! SubtestType)
```

Run a child test and associate its result with the enclosing test.

#### do-test!

```scheme def
(do-test! test CONTEXT param body rest ...)
```

Run a test inside its dynamic context and collect its outcome.

#### notice

```scheme def
(notice #f ctx args ...)
(notice type ctx args ...)
```

Emit a report when the configured verbosity permits the requested level.

#### raise-test-error

```scheme def
(raise-test-error where message irritants ...)
```

Signal a `TestError` with the operation, message and additional diagnostic values.

### Procedures

#### current-test-case

```scheme def
(current-test-case)
(current-test-case value)
```

Dynamic binding for the case whose checks are currently running.

#### current-test-config

```scheme def
(current-test-config)
(current-test-config value)
```

Dynamic configuration used by the current test run.

#### current-test-exit

```scheme def
(current-test-exit)
(current-test-exit value)
```

Dynamic exit procedure that receives the result when a test terminates early.

#### current-test-harness

```scheme def
(current-test-harness)
(current-test-harness value)
```

Dynamic binding for the harness running the current tests.

#### current-test-module

```scheme def
(current-test-module)
(current-test-module value)
```

Dynamic binding for the module whose suites are running.

#### current-test-object

```scheme def
(def (current-test-object))
```

Return the innermost active test object or `#f` outside a test run.

#### current-test-suite

```scheme def
(current-test-suite)
(current-test-suite value)
```

Dynamic binding for the suite that receives newly registered test cases.

#### current-test-verbosity

```scheme def
(def (current-test-verbosity)
  => :fixnum)
```

Read the configured verbosity, defaulting to error reporting outside a configured
run.

#### display-context

```scheme def
(def (display-context ctx flush?))
```

Print the test context, optionally flushing the output.

#### display-test-error

```scheme def
(def (display-test-error e))
```

Render the details of a test failure for the current report.

#### notice-error

```scheme def
(def (notice-error ctx e))
```

Report an exception together with the test context that produced it.

#### notice-info

```scheme def
(def (notice-info t ctx))
```

Report test progress at the supplied verbosity level.

#### test-case!

```scheme def
(def (test-case! (tc : TestCase))
  => TestResult)
```

Run one case and collect the outcomes of its checks.

#### test-case-add!

```scheme def
(def (test-case-add! (tc   : TestCase))
  => :void)
```

Append the case to the current suite's sequence of subtests.

#### test-check!

```scheme def
(def (test-check! (desc : :t) (where : :string) (thunk : :procedure))
  => :void)
```

Run the check and record its result on the innermost active test object. On
failure, pass the result to the enclosing test's exit procedure.

#### test-do-check!

```scheme def
(def (test-do-check! (desc : :t) (where : :string) (thunk : :procedure))
  => TestResult)
```

Run the check thunk and return a result that carries the description and failure
context.

#### test-exit!

```scheme def
(def (test-exit! (result : TestResult)))
```

Pass a result to the active test exit procedure. Outside a test context this
raises a test error.

#### test-harness! {#test-harness-mutator}

```scheme def
(def (test-harness! (harness : TestHarness))
  => TestResult)
```

Run the modules registered with the harness and combine their results.

#### test-module!

```scheme def
(def (test-module! (mod : TestModule))
  => TestResult)
```

Run the suites belonging to one module and collect their results.

#### test-result-error

```scheme def
(def (test-result-error ctx e)
  => TestResult)
```

Construct a failure result for a single exception in the supplied context.

#### test-result-error? {#test-result-error-p}

```scheme def
(def (test-result-error? (result : TestResult))
  => :boolean)
```

Test whether the result reports an error, including an aggregate of child
failures.

#### test-result-errors

```scheme def
(def (test-result-errors ctx (errors : List))
  => TestResult)
```

Construct a result containing the given list of failures.

#### test-result-ok

```scheme def
(def (test-result-ok ctx)
  => TestResult)
```

Construct a successful result for the given test context.

#### test-result-ok? {#test-result-ok-p}

```scheme def
(def (test-result-ok? (result : TestResult))
  => :boolean)
```

Test whether the result indicates success.

#### test-run!

```scheme def
(def (test-run! (harness : TestHarness))
  => TestResult)
```

Run the harness with its configured output capture and return the overall result.

#### test-suite!

```scheme def
(def (test-suite! (suite : TestSuite))
  => TestResult)
```

Run the cases registered in a suite and combine their outcomes.

#### test-summarize-results

```scheme def
(def (test-summarize-results (ctx : :t) (results : List))
  => TestResult)
```

Retain the failing child results in a single report or return success if there
were none.
