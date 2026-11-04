#include <cstdio>
#include <cstdlib>
#include <cassert>
#include <cstring>
#include <unistd.h>
#include <sys/fcntl.h>

#define TESTFILE "test.txt"

int main(int argc, char** argv) {
    // Overwrite `test.txt`
    FILE* f = fopen(TESTFILE, "w");
    fputs("CS 61 sucks\n", f);
    fclose(f);

    // Read first part of `test.txt`
    int fd = open(TESTFILE, O_RDONLY);
    assert(fd >= 0);

    char buf[1024];
    fprintf(stderr, "Reading 6 bytes from `test.txt`...\n");
    ssize_t nr;
    f = fdopen(fd, "r");
    assert(f);
    nr = fread(buf, 1, 6, f);
    assert(nr == 6);

    // Give user a chance to play
    fprintf(stderr, "Now modify `test.txt` and then type `exit`!\n");
    int x = system("sh");
    (void) x;

    // Read rest of `test.txt`
    fprintf(stderr, "Reading more of `test.txt`...\n");
    ssize_t nr2;
    nr2 = fread(&buf[nr], 1, sizeof(buf) - nr, f);
    assert(nr2 >= 0 && size_t(nr + nr2) <= sizeof(buf));

    // Print the result
    fprintf(stderr, "How is CS 61?\n");
    printf("%.*s\n", int(nr + nr2), buf);
}
