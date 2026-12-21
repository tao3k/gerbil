// Devices for device.ss that aren't files: file descriptor -> { ready(output), close(), closed,
// waiters }. They have their own numbers, above those of files.
(() => {
  const devices = new Map();
  let last = 2 ** 20;
  return {
    get: (fd) => devices.get(fd),
    add(device) {
      devices.set(++last, Object.assign(device, { closed: false, waiters: [] }));
      return last;
    },
    // call this when a device may be ready
    wake(device) {
      const waiters = device.waiters;
      device.waiters = [];
      for (const check of waiters) check();
    },
    close(fd) {
      const device = devices.get(fd);
      devices.delete(fd);
      device.closed = true;
      device.close();
      this.wake(device);
      return 0;
    },
    // => false for a timeout. Without one, seconds is false.
    wait(fd, output, seconds) {
      const device = devices.get(fd);
      if (!device || device.ready(output)) return true;
      return new Promise((resolve) => {
        let timer;
        const check = () => {
          if (!device.closed && !device.ready(output)) { device.waiters.push(check); return; }
          clearTimeout(timer);
          resolve(true);
        };
        device.waiters.push(check);
        if (seconds !== false) {
          timer = setTimeout(() => {
            device.waiters = device.waiters.filter((other) => other !== check);
            resolve(false);
          }, Math.min(seconds * 1000, 2 ** 31 - 1));
        }
      });
    },
  };
})()
