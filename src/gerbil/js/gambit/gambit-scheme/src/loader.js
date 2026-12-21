// This is linked in after gambit's library, inside the function that hides the names of
// the program, and after module.js; see names.sh.

RTS.modules = new Map();                // path -> function, from load in host.js

// Load a compiled module, which is a function from load in host.js or a file. The file
// needs eval, but as the module gets RTS it doesn't have to see the names here.
_os_load_object_file = (path, linker_name) => {
  let run = RTS.modules.get(path);
  if (!run) {
    let code;
    try {
      code = _os_fs.readFileSync(path, 'utf8');
    } catch (exn) {
      if (exn instanceof Error && 'code' in exn) return _host2scm(_os_encode_error(exn));
      throw exn;
    }
    run = (0, eval)(moduleFunction(code, RTS.registers));
  }
  run(RTS);
  return [[_module_latest_registered], null, false];
};

// A Gerbil procedure that went to JavaScript is itself again when it comes back, instead
// of a function that returns a promise.
const procedures = new WeakMap();       // JavaScript function -> procedure
const procedure2host = _procedure2host;
const function2scm = _function2scm;
_procedure2host = (proc) => {
  const fn = procedure2host(proc);
  procedures.set(fn, proc);
  return fn;
};
_function2scm = (fn) => procedures.get(fn) ?? function2scm(fn);

// Like gambit's, which converts the result to JavaScript twice: that breaks strings and
// procedures.
_async_call = (need_result, thread, proc, args) => new Promise((resolve, reject) => {
  const done = (err, result) => {
    if (err === null) resolve(result);
    else reject(new Error(err));
  };
  _callback_queue.write([thread, need_result && _function2scm(done), proc, ...args]);
  // This can run scheme code, and after resolve nobody would see its exceptions
  if (!need_result) resolve();
});

// Gambit's versions evaluate code that has the names of the conversions as global names.
const define = (name, params, body) =>
  (0, eval)(`(_scm2host, _host2scm) => { ${name} = function (${params}) {${body}\n}; }`)(
    _scm2host, _host2scm);
_host_define_function = (name, params, header, expr) =>
  define(name, params, `${header}\n return ${expr};`);
_host_define_procedure = (name, params, header, stmts) =>
  define(name, params, `${header}\n${stmts}`);

// Give procedures to the page that started the program with host.js.
const embed = (procedures) => {
  // Run each call from JavaScript in a new thread. By default it interrupts the current
  // one, and when that is gambit's callback loop, a call that waits for a promise is a
  // deadlock.
  const call = _async_call;
  _async_call = (need_result, thread, proc, args) => call(need_result, true, proc, args);

  // a program that only waits for calls shouldn't keep node alive
  const select = _os_condvar_select;
  _os_condvar_select = (devices, timeout) => {
    const result = select(devices, timeout);
    // only node's timers have hasRef: in gjs, unref frees the timer; there may be none
    const timer = _os_condvar_select_resume_timeoutId;
    if (timeout === true && timer?.hasRef) timer.unref();
    return result;
  };

  const functions = { RTS };
  for (const name in procedures) functions[name] = _scm2host(procedures[name]);
  _ready(functions);
};
