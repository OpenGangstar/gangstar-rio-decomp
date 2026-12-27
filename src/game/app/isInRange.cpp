// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
template <class T>
class GameAllocator;

namespace std {
template <class T, class Allocator>
class vector {
public:
    unsigned int size() const { return finish - start; }
    T &operator[](unsigned int index) { return start[index]; }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

// The ranges are pairs of bounds. Retail reads the lower bound at index i, not at 2 * i, so it is
// right only for the first pair.
bool isInRange(int value, std::vector<int, GameAllocator<int> > &ranges)
{
    const int count = ranges.size() / 2;
    for (int i = 0; i < count; ++i) {
        if (ranges[i] <= value && value <= ranges[i * 2 + 1])
            return true;
    }
    return false;
}
