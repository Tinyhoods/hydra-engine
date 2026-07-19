#include <cstdio>

int main()
{
    std::printf("FORGE: hello, engine.\n");
    std::printf("  compiler (_MSC_VER) : %d\n", _MSC_VER);
    std::printf("  __cplusplus         : %ld\n", (long)__cplusplus);
    std::printf("  pointer size        : %zu bytes\n", sizeof(void*));
    return 0;
}
