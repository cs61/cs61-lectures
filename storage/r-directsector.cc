#include "iobench.hh"
bool quiet = false;
double start_tstamp;

int main(int argc, char* argv[]) {
#ifndef O_DIRECT
    fprintf(stderr, "ERROR: O_DIRECT not supported here\n");
# define O_DIRECT 0
#endif
#ifndef O_DSYNC
# define O_DSYNC 0
#endif

    int fd = STDIN_FILENO;
    if (isatty(fd)) {
        fd = open(DATAFILE, O_RDONLY | O_DIRECT | O_DSYNC);
    }
    if (fd < 0) {
        perror("open");
        exit(1);
    }

    size_t size = filesize(fd);
    parse_arguments(argc, argv, &size, nullptr);

    // `O_DIRECT` requires sector-aligned buffers
    size_t block_size = 512;
    char* buf;
    if (posix_memalign((void**) &buf, 512, block_size) != 0) {
        perror("posix_memalign");
        exit(1);
    }

    start_tstamp = tstamp();
    size_t n = 0;
    while (n < size) {
        ssize_t r = read(fd, buf, block_size);
        if (r == -1) {
            perror("read");
            exit(1);
        } else if (r != (ssize_t) block_size) {
            break;
        }
        n += r;
        if (n % PRINT_FREQUENCY == 0) {
            report(n);
        }
    }

    close(fd);
    report(n, true);
    free(buf);
}
