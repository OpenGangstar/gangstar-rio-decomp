// FLAGS: -fno-strict-aliasing -fsigned-char
namespace Endian {

inline bool isLittle()
{
    int one = 1;
    return *reinterpret_cast<char *>(&one) != 0;
}

template <typename T>
void SwapFromLittleToSystem(T *value)
{
    if (isLittle())
        return;
    char *first = reinterpret_cast<char *>(value);
    char *last = first + sizeof(T) - 1;
    for (; first < last; ++first, --last) {
        *first ^= *last;
        *last ^= *first;
        *first ^= *last;
    }
}

// Retail has these instances as separate functions.
template void SwapFromLittleToSystem<int>(int *value);
template void SwapFromLittleToSystem<unsigned int>(unsigned int *value);

}
