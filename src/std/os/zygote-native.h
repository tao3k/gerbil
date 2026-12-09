/* -*- C -*-
 * Native POSIX Copy-on-Write Test Zygote primitives for Gerbil (:std/os/zygote).
 *
 * Fail-closed guarantees:
 *   1. gerbil_zygote_os_thread_count() inspects exact kernel OS thread count
 *      (Darwin task_threads / Linux /proc/self/status) and returns -1 on
 *      unsupported platforms.
 *   2. gerbil_zygote_fork_safe() atomically verifies os_thread_count == 1
 *      immediately before calling fork(); returns -2 if multi-threaded.
 *   3. Raw AF_UNIX + poll(2) I/O avoids opening Gambit kqueue/async devices in
 *      the single-threaded Zygote parent and detects client POLLHUP immediately.
 */

#ifndef GERBIL_STD_OS_ZYGOTE_NATIVE_H
#define GERBIL_STD_OS_ZYGOTE_NATIVE_H

#if defined(__APPLE__) || defined(__linux__)
#define GERBIL_ZYGOTE_POSIX 1
#include <errno.h>
#include <fcntl.h>
#include <poll.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/file.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/time.h>
#include <sys/types.h>
#include <sys/un.h>
#include <sys/wait.h>
#include <unistd.h>
#ifdef __APPLE__
#include <mach/mach.h>
#endif
#else
#define GERBIL_ZYGOTE_POSIX 0
#endif

static int gerbil_zygote_supported(void) {
#if GERBIL_ZYGOTE_POSIX
  return 1;
#else
  return 0;
#endif
}

static int gerbil_zygote_os_thread_count(void) {
#if defined(__APPLE__)
  thread_act_array_t list = NULL;
  mach_msg_type_number_t count = 0;
  kern_return_t kr = task_threads(mach_task_self(), &list, &count);
  if (kr != KERN_SUCCESS) return -1;
  for (mach_msg_type_number_t i = 0; i < count; i++) {
    mach_port_deallocate(mach_task_self(), list[i]);
  }
  vm_deallocate(mach_task_self(), (vm_address_t)list, count * sizeof(thread_act_t));
  return (int)count;
#elif defined(__linux__)
  FILE *fp = fopen("/proc/self/status", "r");
  if (!fp) return -1;
  char line[256];
  int count = -1;
  while (fgets(line, sizeof(line), fp) != NULL) {
    if (strncmp(line, "Threads:", 8) == 0) {
      count = atoi(line + 8);
      break;
    }
  }
  fclose(fp);
  return count;
#else
  return -1;
#endif
}

static int gerbil_zygote_itimer_active(const struct itimerval *tv) {
  return tv->it_interval.tv_sec != 0 || tv->it_interval.tv_usec != 0 ||
         tv->it_value.tv_sec != 0 || tv->it_value.tv_usec != 0;
}

static int gerbil_zygote_fork_safe(void) {
#if GERBIL_ZYGOTE_POSIX
  if (gerbil_zygote_os_thread_count() != 1) {
    return -2;
  }
  struct itimerval itv_real, itv_virt, itv_prof;
  int has_real = (getitimer(ITIMER_REAL, &itv_real) == 0 && gerbil_zygote_itimer_active(&itv_real));
  int has_virt = (getitimer(ITIMER_VIRTUAL, &itv_virt) == 0 && gerbil_zygote_itimer_active(&itv_virt));
  int has_prof = (getitimer(ITIMER_PROF, &itv_prof) == 0 && gerbil_zygote_itimer_active(&itv_prof));
  fflush(NULL);
  pid_t p = fork();
  if (p == 0) {
    /* POSIX fork(2) clears interval timers in the child; restore Gambit's
       preemptive heartbeat timer immediately so multithreaded tests progress. */
    if (has_real) (void)setitimer(ITIMER_REAL, &itv_real, NULL);
    if (has_virt) (void)setitimer(ITIMER_VIRTUAL, &itv_virt, NULL);
    if (has_prof) (void)setitimer(ITIMER_PROF, &itv_prof, NULL);
  }
  return (int)p;
#else
  return -2;
#endif
}

static int gerbil_zygote_lock_open(const char *path) {
#if GERBIL_ZYGOTE_POSIX
  int fd = open(path, O_RDWR | O_CREAT | O_CLOEXEC, 0600);
  if (fd < 0) return -1;
  if (flock(fd, LOCK_EX | LOCK_NB) < 0) {
    close(fd);
    return -1;
  }
  return fd;
#else
  (void)path;
  return -1;
#endif
}

static void gerbil_zygote_set_nosigpipe(int fd) {
#if defined(__APPLE__) && defined(SO_NOSIGPIPE)
  int one = 1;
  (void)setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &one, sizeof(one));
#else
  (void)fd;
#endif
}

static int gerbil_zygote_unix_listen(const char *sock_path) {
#if GERBIL_ZYGOTE_POSIX
  size_t plen = strlen(sock_path);
  struct sockaddr_un addr;
  if (plen == 0 || plen >= sizeof(addr.sun_path)) return -1;

  int fd = socket(AF_UNIX, SOCK_STREAM, 0);
  if (fd < 0) return -1;

  (void)fcntl(fd, F_SETFD, FD_CLOEXEC);
  int fl = fcntl(fd, F_GETFL, 0);
  if (fl >= 0) (void)fcntl(fd, F_SETFL, fl | O_NONBLOCK);
  gerbil_zygote_set_nosigpipe(fd);

  unlink(sock_path);
  memset(&addr, 0, sizeof(addr));
  addr.sun_family = AF_UNIX;
  memcpy(addr.sun_path, sock_path, plen + 1);

  if (bind(fd, (struct sockaddr *)&addr, (socklen_t)sizeof(addr)) < 0) {
    close(fd);
    return -1;
  }
  (void)chmod(sock_path, 0600);
  if (listen(fd, 64) < 0) {
    close(fd);
    unlink(sock_path);
    return -1;
  }
  return fd;
#else
  (void)sock_path;
  return -1;
#endif
}

static int gerbil_zygote_unix_accept(int lfd) {
#if GERBIL_ZYGOTE_POSIX
  int cfd;
  do {
    cfd = accept(lfd, NULL, NULL);
  } while (cfd < 0 && errno == EINTR);
  if (cfd < 0) return -1;
  (void)fcntl(cfd, F_SETFD, FD_CLOEXEC);
  int fl = fcntl(cfd, F_GETFL, 0);
  if (fl >= 0) (void)fcntl(cfd, F_SETFL, fl | O_NONBLOCK);
  gerbil_zygote_set_nosigpipe(cfd);
  return cfd;
#else
  (void)lfd;
  return -1;
#endif
}

static int gerbil_zygote_unix_connect(const char *sock_path) {
#if GERBIL_ZYGOTE_POSIX
  size_t plen = strlen(sock_path);
  struct sockaddr_un addr;
  if (plen == 0 || plen >= sizeof(addr.sun_path)) return -1;

  int fd = socket(AF_UNIX, SOCK_STREAM, 0);
  if (fd < 0) return -1;
  (void)fcntl(fd, F_SETFD, FD_CLOEXEC);
  gerbil_zygote_set_nosigpipe(fd);

  memset(&addr, 0, sizeof(addr));
  addr.sun_family = AF_UNIX;
  memcpy(addr.sun_path, sock_path, plen + 1);

  int rc;
  do {
    rc = connect(fd, (struct sockaddr *)&addr, (socklen_t)sizeof(addr));
  } while (rc < 0 && errno == EINTR);
  if (rc < 0) {
    close(fd);
    return -1;
  }
  int fl = fcntl(fd, F_GETFL, 0);
  if (fl >= 0) (void)fcntl(fd, F_SETFL, fl | O_NONBLOCK);
  return fd;
#else
  (void)sock_path;
  return -1;
#endif
}

/* Poll up to two FDs. Returns bitmask:
 *   bit 0 (1): fd1 POLLIN
 *   bit 1 (2): fd2 POLLIN
 *   bit 2 (4): fd2 POLLHUP or POLLERR (disconnect)
 */
static int gerbil_zygote_poll_two(int fd1, int fd2, int timeout_ms) {
#if GERBIL_ZYGOTE_POSIX
  struct pollfd pfds[2];
  nfds_t nfds = 0;
  int idx1 = -1, idx2 = -1;
  if (fd1 >= 0) {
    idx1 = (int)nfds;
    pfds[nfds].fd = fd1;
    pfds[nfds].events = POLLIN;
    pfds[nfds].revents = 0;
    nfds++;
  }
  if (fd2 >= 0) {
    idx2 = (int)nfds;
    pfds[nfds].fd = fd2;
    pfds[nfds].events = POLLIN;
    pfds[nfds].revents = 0;
    nfds++;
  }
  if (nfds == 0) {
    if (timeout_ms > 0) usleep((useconds_t)timeout_ms * 1000U);
    return 0;
  }
  int rc;
  do {
    rc = poll(pfds, nfds, timeout_ms);
  } while (rc < 0 && errno == EINTR);
  if (rc <= 0) return 0;
  int mask = 0;
  if (idx1 >= 0 && (pfds[idx1].revents & POLLIN)) mask |= 1;
  if (idx2 >= 0) {
    if (pfds[idx2].revents & POLLIN) mask |= 2;
    if (pfds[idx2].revents & (POLLHUP | POLLERR | POLLNVAL)) mask |= 4;
  }
  return mask;
#else
  (void)fd1; (void)fd2; (void)timeout_ms;
  return 0;
#endif
}

/* Read one newline-terminated chunk into a dynamically grown buffer.
 * Caller owns returned malloc'd string when *out_status > 0.
 * *out_status: >0 length (excluding \n), 0 EOF, -2 timeout, -1 error.
 */
static char *gerbil_zygote_fd_read_line(int fd, int timeout_ms, int *out_status) {
#if GERBIL_ZYGOTE_POSIX
  size_t cap = 4096;
  size_t len = 0;
  char *buf = (char *)malloc(cap);
  if (!buf) {
    *out_status = -1;
    return NULL;
  }
  for (;;) {
    char ch = 0;
    ssize_t n = recv(fd, &ch, 1, 0);
    if (n == 1) {
      if (ch == '\n') {
        buf[len] = '\0';
        *out_status = (int)len;
        return buf;
      }
      if (len + 2 >= cap) {
        if (cap >= (64U * 1024U * 1024U)) {
          free(buf);
          *out_status = -1;
          return NULL;
        }
        cap *= 2;
        char *nb = (char *)realloc(buf, cap);
        if (!nb) {
          free(buf);
          *out_status = -1;
          return NULL;
        }
        buf = nb;
      }
      buf[len++] = ch;
    } else if (n == 0) {
      if (len > 0) {
        buf[len] = '\0';
        *out_status = (int)len;
        return buf;
      }
      free(buf);
      *out_status = 0;
      return NULL;
    } else {
      if (errno == EINTR) continue;
      if (errno == EAGAIN || errno == EWOULDBLOCK) {
        struct pollfd pfd;
        pfd.fd = fd;
        pfd.events = POLLIN;
        pfd.revents = 0;
        int prc;
        do {
          prc = poll(&pfd, 1, (len > 0 && timeout_ms < 5000) ? 5000 : timeout_ms);
        } while (prc < 0 && errno == EINTR);
        if (prc == 0) {
          free(buf);
          *out_status = (len == 0) ? -2 : -1;
          return NULL;
        }
        if (prc < 0) {
          free(buf);
          *out_status = -1;
          return NULL;
        }
        continue;
      }
      free(buf);
      *out_status = -1;
      return NULL;
    }
  }
#else
  (void)fd; (void)timeout_ms;
  *out_status = -1;
  return NULL;
#endif
}

static int gerbil_zygote_fd_write_all(int fd, const char *data, size_t len) {
#if GERBIL_ZYGOTE_POSIX
  size_t off = 0;
#ifdef MSG_NOSIGNAL
  int flags = MSG_NOSIGNAL;
#else
  int flags = 0;
#endif
  while (off < len) {
    ssize_t n = send(fd, data + off, len - off, flags);
    if (n > 0) {
      off += (size_t)n;
    } else if (n < 0 && errno == EINTR) {
      continue;
    } else if (n < 0 && (errno == EAGAIN || errno == EWOULDBLOCK)) {
      struct pollfd pfd;
      pfd.fd = fd;
      pfd.events = POLLOUT;
      pfd.revents = 0;
      int prc;
      do {
        prc = poll(&pfd, 1, 5000);
      } while (prc < 0 && errno == EINTR);
      if (prc <= 0) return -1;
    } else {
      return -1;
    }
  }
  return 0;
#else
  (void)fd; (void)data; (void)len;
  return -1;
#endif
}

static void gerbil_zygote_fd_close(int fd) {
#if GERBIL_ZYGOTE_POSIX
  if (fd >= 0) close(fd);
#else
  (void)fd;
#endif
}

static int gerbil_zygote_child_prepare_io(const char *out_path, const char *cwd,
                                          int close_fd1, int close_fd2, int close_fd3) {
#if GERBIL_ZYGOTE_POSIX
  (void)setpgid(0, 0);
  if (close_fd1 >= 3) close(close_fd1);
  if (close_fd2 >= 3 && close_fd2 != close_fd1) close(close_fd2);
  if (close_fd3 >= 3 && close_fd3 != close_fd1 && close_fd3 != close_fd2) close(close_fd3);

  int devnull = open("/dev/null", O_RDONLY);
  if (devnull >= 0) {
    dup2(devnull, 0);
    if (devnull > 2) close(devnull);
  }
  if (out_path && out_path[0] != '\0') {
    int ofd = open(out_path, O_WRONLY | O_CREAT | O_TRUNC, 0600);
    if (ofd < 0) return -1;
    dup2(ofd, 1);
    dup2(ofd, 2);
    if (ofd > 2) close(ofd);
  }
  if (cwd && cwd[0] != '\0') {
    if (chdir(cwd) < 0) return -1;
  }
  return 0;
#else
  (void)out_path; (void)cwd; (void)close_fd1; (void)close_fd2; (void)close_fd3;
  return -1;
#endif
}

static void gerbil_zygote_child_exit(int code) {
#if GERBIL_ZYGOTE_POSIX
  fflush(NULL);
  _exit(code);
#else
  exit(code);
#endif
}

static int gerbil_zygote_waitpid_any(int *out_exit, int *out_sig) {
#if GERBIL_ZYGOTE_POSIX
  int st = 0;
  pid_t p = waitpid(-1, &st, WNOHANG);
  if (p > 0) {
    if (WIFEXITED(st)) {
      *out_exit = WEXITSTATUS(st);
      *out_sig = 0;
    } else if (WIFSIGNALED(st)) {
      *out_exit = 128 + WTERMSIG(st);
      *out_sig = WTERMSIG(st);
    } else {
      *out_exit = 42;
      *out_sig = 0;
    }
  }
  return (int)p;
#else
  *out_exit = 0;
  *out_sig = 0;
  return 0;
#endif
}

static int gerbil_zygote_kill_pid(int pid, int sig) {
#if GERBIL_ZYGOTE_POSIX
  if (pid <= 0) return -1;
  (void)kill((pid_t)(-pid), sig);
  return kill((pid_t)pid, sig);
#else
  (void)pid; (void)sig;
  return -1;
#endif
}

static int gerbil_zygote_stat_sig(const char *path,
                                  long long *out_sec,
                                  long long *out_nsec,
                                  long long *out_size,
                                  long long *out_ino) {
#if GERBIL_ZYGOTE_POSIX
  struct stat st;
  if (stat(path, &st) != 0) return -1;
  *out_sec = (long long)st.st_mtime;
#if defined(__APPLE__)
  *out_nsec = (long long)st.st_mtimespec.tv_nsec;
#elif defined(__linux__)
  *out_nsec = (long long)st.st_mtim.tv_nsec;
#else
  *out_nsec = 0;
#endif
  *out_size = (long long)st.st_size;
  *out_ino = (long long)st.st_ino;
  return 0;
#else
  (void)path; *out_sec = 0; *out_nsec = 0; *out_size = 0; *out_ino = 0;
  return -1;
#endif
}

static int gerbil_zygote_setsid_detach(void) {
#if GERBIL_ZYGOTE_POSIX
  (void)setsid();
  (void)signal(SIGPIPE, SIG_IGN);
  int devnull = open("/dev/null", O_RDWR);
  if (devnull >= 0) {
    dup2(devnull, 0);
    dup2(devnull, 1);
    dup2(devnull, 2);
    if (devnull > 2) close(devnull);
  }
  return 0;
#else
  return -1;
#endif
}

static int gerbil_zygote_getuid(void) {
#if GERBIL_ZYGOTE_POSIX
  return (int)getuid();
#else
  return 0;
#endif
}

#if GERBIL_ZYGOTE_POSIX
static int gerbil_zygote_sigchld_pipe[2] = { -1, -1 };

static void gerbil_zygote_sigchld_handler(int sig) {
  (void)sig;
  int saved_errno = errno;
  if (gerbil_zygote_sigchld_pipe[1] >= 0) {
    char b = 'C';
    ssize_t r = write(gerbil_zygote_sigchld_pipe[1], &b, 1);
    (void)r;
  }
  errno = saved_errno;
}
#endif

/* Install async-signal-safe SIGCHLD self-pipe for sub-millisecond child-exit wakeups. */
static int gerbil_zygote_sigchld_init(void) {
#if GERBIL_ZYGOTE_POSIX
  if (gerbil_zygote_sigchld_pipe[0] >= 0) {
    return gerbil_zygote_sigchld_pipe[0];
  }
  int p[2];
  if (pipe(p) < 0) return -1;
  for (int i = 0; i < 2; i++) {
    (void)fcntl(p[i], F_SETFD, FD_CLOEXEC);
    int fl = fcntl(p[i], F_GETFL, 0);
    if (fl >= 0) (void)fcntl(p[i], F_SETFL, fl | O_NONBLOCK);
  }
  gerbil_zygote_sigchld_pipe[0] = p[0];
  gerbil_zygote_sigchld_pipe[1] = p[1];
  struct sigaction sa;
  memset(&sa, 0, sizeof(sa));
  sa.sa_handler = gerbil_zygote_sigchld_handler;
  sigemptyset(&sa.sa_mask);
  sa.sa_flags = SA_RESTART | SA_NOCLDSTOP;
  if (sigaction(SIGCHLD, &sa, NULL) < 0) {
    close(p[0]);
    close(p[1]);
    gerbil_zygote_sigchld_pipe[0] = -1;
    gerbil_zygote_sigchld_pipe[1] = -1;
    return -1;
  }
  return p[0];
#else
  return -1;
#endif
}

static void gerbil_zygote_sigchld_drain(int rfd) {
#if GERBIL_ZYGOTE_POSIX
  if (rfd < 0) return;
  char buf[64];
  while (read(rfd, buf, sizeof(buf)) > 0) {
    /* drain all pending wakeup bytes */
  }
#else
  (void)rfd;
#endif
}

static void gerbil_zygote_sigchld_reset_child(void) {
#if GERBIL_ZYGOTE_POSIX
  (void)signal(SIGCHLD, SIG_DFL);
  if (gerbil_zygote_sigchld_pipe[0] >= 0) {
    close(gerbil_zygote_sigchld_pipe[0]);
    gerbil_zygote_sigchld_pipe[0] = -1;
  }
  if (gerbil_zygote_sigchld_pipe[1] >= 0) {
    close(gerbil_zygote_sigchld_pipe[1]);
    gerbil_zygote_sigchld_pipe[1] = -1;
  }
#endif
}

/* Single poll(2) over listen_fd, sigchld_rfd, and n_clients client FDs.
 * out_masks must have length >= 2 + n_clients:
 *   out_masks[0]: listen_fd  (1 = POLLIN)
 *   out_masks[1]: sigchld_rfd (1 = POLLIN)
 *   out_masks[2+i]: client_fds[i] (1 = POLLIN, 4 = POLLHUP|POLLERR|POLLNVAL)
 */
static int gerbil_zygote_poll_many(int listen_fd, int sigchld_rfd,
                                   const int *client_fds, int n_clients,
                                   int timeout_ms, int *out_masks) {
#if GERBIL_ZYGOTE_POSIX
  int total = 2 + (n_clients > 0 ? n_clients : 0);
  struct pollfd stack_pfds[66];
  struct pollfd *pfds = stack_pfds;
  if (total > 66) {
    pfds = (struct pollfd *)malloc((size_t)total * sizeof(struct pollfd));
    if (!pfds) return -1;
  }
  for (int i = 0; i < total; i++) {
    out_masks[i] = 0;
  }
  nfds_t nfds = 0;
  int idx_map_stack[66];
  int *idx_map = idx_map_stack;
  if (total > 66) {
    idx_map = (int *)malloc((size_t)total * sizeof(int));
    if (!idx_map) {
      free(pfds);
      return -1;
    }
  }
  if (listen_fd >= 0) {
    idx_map[nfds] = 0;
    pfds[nfds].fd = listen_fd;
    pfds[nfds].events = POLLIN;
    pfds[nfds].revents = 0;
    nfds++;
  }
  if (sigchld_rfd >= 0) {
    idx_map[nfds] = 1;
    pfds[nfds].fd = sigchld_rfd;
    pfds[nfds].events = POLLIN;
    pfds[nfds].revents = 0;
    nfds++;
  }
  for (int i = 0; i < n_clients; i++) {
    if (client_fds[i] >= 0) {
      idx_map[nfds] = 2 + i;
      pfds[nfds].fd = client_fds[i];
      pfds[nfds].events = POLLIN;
      pfds[nfds].revents = 0;
      nfds++;
    }
  }
  int rc = 0;
  if (nfds == 0) {
    if (timeout_ms > 0) usleep((useconds_t)timeout_ms * 1000U);
  } else {
    do {
      rc = poll(pfds, nfds, timeout_ms);
    } while (rc < 0 && errno == EINTR);
    if (rc > 0) {
      for (nfds_t k = 0; k < nfds; k++) {
        int slot = idx_map[k];
        short rev = pfds[k].revents;
        int m = 0;
        if (rev & POLLIN) m |= 1;
        if (slot >= 2 && (rev & (POLLHUP | POLLERR | POLLNVAL))) m |= 4;
        out_masks[slot] = m;
      }
    }
  }
  if (total > 66) {
    free(idx_map);
    free(pfds);
  }
  return rc;
#else
  (void)listen_fd; (void)sigchld_rfd; (void)client_fds; (void)n_clients;
  (void)timeout_ms; (void)out_masks;
  return -1;
#endif
}

/* Non-blocking chunk read for multiplexed server client FDs.
 * *out_status: >0 bytes read, 0 EOF, -2 EAGAIN/would-block, -1 error.
 */
static char *gerbil_zygote_fd_read_nonblock(int fd, int *out_status) {
#if GERBIL_ZYGOTE_POSIX
  char tmp[16384];
  ssize_t n;
  do {
    n = recv(fd, tmp, sizeof(tmp), 0);
  } while (n < 0 && errno == EINTR);
  if (n > 0) {
    char *buf = (char *)malloc((size_t)n + 1);
    if (!buf) {
      *out_status = -1;
      return NULL;
    }
    memcpy(buf, tmp, (size_t)n);
    buf[n] = '\0';
    *out_status = (int)n;
    return buf;
  } else if (n == 0) {
    *out_status = 0;
    return NULL;
  } else {
    if (errno == EAGAIN || errno == EWOULDBLOCK) {
      *out_status = -2;
      return NULL;
    }
    *out_status = -1;
    return NULL;
  }
#else
  (void)fd;
  *out_status = -1;
  return NULL;
#endif
}

#endif /* GERBIL_STD_OS_ZYGOTE_NATIVE_H */
