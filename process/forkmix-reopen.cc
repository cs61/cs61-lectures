#include <cstdio>
#include <cassert>
#include <unistd.h>

#define TESTFILE "forkmix-test.txt"

int main() {
    // fork one child
    pid_t p1 = fork();
    assert(p1 >= 0);

    const char* identity;
    if (p1 == 0) {
        identity = "BABY\n";
    } else {
        identity = "mama\n";
    }

    // each process opens `forkmix-test.txt` separately, *after* the fork
    FILE* f = fopen(TESTFILE, "w");
    assert(f);

    // print process’s identity 1,000,000 times, using stdio
    for (int i = 0; i != 1000000; ++i) {
        fputs(identity, f);
    }
    fclose(f);
}
