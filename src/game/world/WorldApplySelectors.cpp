// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// World::ApplySelectors(), split from World.cpp because it needs the layout of the level-of-detail ranges.
// Member names of ILodSelector and MyLodRanges are inferred.
typedef unsigned int size_t;

template<class T> class GameAllocator {};

namespace std {

template<class T, class Allocator> class vector {
public:
    size_t size() const { return finish - start; }
    T &operator[](size_t index) { return start[index]; }

private:
    Allocator allocator;
    T *start;
    T *finish;
    T *limit;
};

}

class ILodSelector {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual unsigned int getLevelCount() const;

    unsigned char unknown_04[8];
    float *distances;
};

// The distances at which the selectors change the level of detail.
class MyLodRanges {
public:
    std::vector<ILodSelector *, GameAllocator<ILodSelector *> > selectors;
    unsigned char unknown_10[40];
    float distances[10];
    float alternateDistances[10];
};

class World {
public:
    virtual ~World();

    void ApplySelectors(MyLodRanges *ranges);

private:
    int unknown_04;
    int unknown_08;
    int unknown_0c;
    int flags;
    bool useAlternateLodRanges;
};

void World::ApplySelectors(MyLodRanges *ranges)
{
    if (!ranges)
        return;
    for (int i = 0; static_cast<unsigned int>(i) < ranges->selectors.size(); ++i) {
        ILodSelector *selector = ranges->selectors[i];
        const bool alternate = useAlternateLodRanges;
        for (int level = 0; static_cast<unsigned int>(level) < selector->getLevelCount() - 1; ++level) {
            if (alternate)
                selector->distances[level] = ranges->alternateDistances[level] * 100.0f;
            else
                selector->distances[level] = ranges->distances[level] * 100.0f;
        }
    }
}
