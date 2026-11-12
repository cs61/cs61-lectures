#include <cstdio>
#include "print_bytes.hh"

int main() {
    int x = 0;
    print_object(x);

    x = x + 1;
    print_object(x);
}
