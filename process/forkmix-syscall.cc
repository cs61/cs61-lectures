#include <cassert>
#include <unistd.h>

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

    // print process’s identity 1,000,000 times, using system calls
    for (int i = 0; i != 1000000; ++i) {
        ssize_t nw = write(STDOUT_FILENO, identity, 5);
        assert(nw == 5);
    }
}
