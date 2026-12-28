/* In a browser there are no other programs, threads, sockets, terminals or libraries to load. The support code finds their
   functions here: each says that it did not work, and the message that Kurz has for that case is shown. */
#include <dirent.h>
#include <fcntl.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <unistd.h>

typedef int web_thread;
typedef struct { int unused; } web_nothing;
#define pthread_t web_thread
#define pthread_attr_t web_nothing
#define pthread_mutex_t web_nothing
#define pthread_cond_t web_nothing
#define PTHREAD_MUTEX_INITIALIZER {0}
#define PTHREAD_COND_INITIALIZER {0}
#define PTHREAD_CREATE_DETACHED 1
#define pthread_attr_init(a) ((void)(a))
#define pthread_attr_destroy(a) ((void)(a))
#define pthread_attr_setstacksize(a, b) ((void)(a))
#define pthread_attr_setdetachstate(a, b) ((void)(a))
#define pthread_create(a, b, c, d) ((void)(a), (void)(b), (void)(c), (void)(d), 1)
#define pthread_join(a, b) ((void)(a))
#define pthread_mutex_lock(a) ((void)(a))
#define pthread_mutex_unlock(a) ((void)(a))
#define pthread_cond_wait(a, b) ((void)(a))
#define pthread_cond_signal(a) ((void)(a))
#define pthread_cond_broadcast(a) ((void)(a))

#define SIGINT 2
#define SIGKILL 9
#define SIGSEGV 11
#define SIGPIPE 13
#define SIGTERM 15
#define SIGWINCH 28
#define SIG_DFL ((void (*)(int))0)
#define SIG_IGN ((void (*)(int))1)
typedef int sig_atomic_t_web;
#define signal(a, b) ((void)(a), (void)(b))
#define raise(a) ((void)(a))
#define kill(a, b) (-1)

#define fork() (-1)
#define pipe(a) ((void)(a), -1)
#define dup2(a, b) (-1)
#define execvp(a, b) (-1)
#define execlp(...) (-1)
#define waitpid(a, b, c) ((void)(b), (pid_t)-1)
#define setsid() (-1)
#define getppid() 1
#define WIFEXITED(a) 0
#define WEXITSTATUS(a) 1
#define WNOHANG 1
#define pause() ((void)0)
#define freopen(a, b, c) ((FILE *)0)

#define RTLD_NOW 2
#define RTLD_LAZY 1
#define RTLD_GLOBAL 256
#define RTLD_DEFAULT ((void *)0)
#define dlopen(a, b) ((void)(a), (void *)0)
#define dlsym(a, b) ((void)(a), (void)(b), (void *)0)
#define dlerror() ""

struct termios { int c_iflag, c_oflag, c_cflag, c_lflag; unsigned char c_cc[32]; };
struct winsize { unsigned short ws_row, ws_col; };
#define TCSANOW 0
#define TCSAFLUSH 2
#define TIOCGWINSZ 1
#define ICANON 2
#define ECHO 8
#define ISIG 1
#define IEXTEN 0x8000
#define IXON 0x400
#define ICRNL 0x100
#define BRKINT 2
#define INPCK 16
#define ISTRIP 32
#define OPOST 1
#define CS8 48
#define VMIN 6
#define VTIME 5
#define tcgetattr(a, b) ((void)(b), -1)
#define tcsetattr(a, b, c) ((void)(c), -1)
#define SIGHUP 1
#define SIGQUIT 3
#define SIGTSTP 20
#define SIGCONT 18
typedef unsigned tcflag_t;
#define ioctl(...) (-1)
#define tzset() ((void)0)
#define POLLIN 1
#define POLLOUT 4
#define POLLERR 8
#define POLLHUP 16
struct pollfd { int fd; short events, revents; };
#define poll(a, b, c) ((void)(a), -1)
#define mkdtemp(a) ((char *)0)
#define AF_INET 2
#define SOCK_STREAM 1
#define SOL_SOCKET 1
#define SO_REUSEADDR 2
#define IPPROTO_TCP 6
#define TCP_NODELAY 1
typedef unsigned socklen_t;
struct sockaddr { unsigned short sa_family; };
struct in_addr { unsigned s_addr; };
struct sockaddr_in { unsigned short sin_family, sin_port; struct in_addr sin_addr; };
#define htons(a) (a)
#define htonl(a) (a)
#define INADDR_ANY 0
#define INADDR_LOOPBACK 0x7f000001
#define inet_pton(a, b, c) (-1)
#define inet_ntop(a, b, c, d) ((void)(b), "")
#define socket(a, b, c) (-1)
#define setsockopt(a, b, c, d, e) ((void)(d), -1)
#define bind(a, b, c) (-1)
#define listen(a, b) (-1)
#define accept(a, b, c) ((void)(b), (void)(c), -1)
#define recv(a, b, c, d) ((void)(b), -1)
#define send(a, b, c, d) ((void)(b), -1)

/* The C library's own versions look for the end of the text first, so going through a long text takes forever */
#include <stdint.h>
#include <string.h>
__attribute__((noinline, no_sanitize("all"))) static char *web_strchr(const char *text, int letter) {
    unsigned char c = (unsigned char)letter;
    for (; (uintptr_t)text & 7; text++) {
        if ((unsigned char)*text == c) return (char *)text;
        if (!*text) return NULL;
    }
    /* Eight at a time: a byte that is 0, or the letter, gives a bit. Words that start before the end stay in memory. */
    const uint64_t ones = 0x0101010101010101u, tops = 0x8080808080808080u;
    for (;; text += 8) {
        uint64_t word, same;
        __builtin_memcpy(&word, text, 8);
        same = word ^ ones * c;
        if (((word - ones) & ~word & tops) | ((same - ones) & ~same & tops)) break;
    }
    for (;; text++) {
        if ((unsigned char)*text == c) return (char *)text;
        if (!*text) return NULL;
    }
}

static inline char *web_strstr(const char *text, const char *part) {
    if (!*part) return (char *)text;
    size_t left = strlen(part + 1);
    for (; (text = web_strchr(text, *part)); text++) if (!strncmp(text + 1, part + 1, left)) return (char *)text;
    return NULL;
}
#define strchr web_strchr
#define strstr web_strstr
