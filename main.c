#include <stdio.h>
#include <stdint.h>
#include <inttypes.h>

extern uint64_t fib(uint64_t n); // Just use 64 bits for all as registers are 64 bits and we aren't using memory currently

int main() {
    uint64_t fibReturnVal = fib(10);

    printf("%" PRIu64 "\n", fibReturnVal);

    return 0;
}