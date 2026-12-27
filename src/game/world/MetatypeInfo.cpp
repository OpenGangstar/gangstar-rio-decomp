// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
typedef __SIZE_TYPE__ size_t;

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);

inline void *operator new(size_t, void *place) throw() { return place; }

// The vector of the game's libstdc++, reduced to the parts used here.
template <class T>
class VectorBase {
public:
    VectorBase() : first(0), last(0), limit(0) {}
    VectorBase(size_t count) : first(0), last(0), limit(0)
    {
        first = count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
        last = first;
        limit = first + count;
    }
    ~VectorBase()
    {
        if (first)
            CustomFree(first, 0);
    }

    T *first;
    T *last;
    T *limit;
};

template <class T>
class Vector : private VectorBase<T> {
public:
    Vector() {}
    Vector(const Vector &other) : VectorBase<T>(other.last - other.first)
    {
        this->last = copy(other.first, other.last, this->first);
    }

private:
    static T *copy(const T *from, const T *to, T *result)
    {
        for (; from != to; ++from, ++result)
            ::new (static_cast<void *>(result)) T(*from);
        return result;
    }
};

void operator delete[](void *memory);

// The meaning of most fields is not known yet.
class MetatypeInfo {
public:
    MetatypeInfo();
    MetatypeInfo(const MetatypeInfo &other);
    ~MetatypeInfo();

private:
    int unknown_00;
    int unknown_04;
    char *unknown_08; // owned
    int unknown_0c;
    int unknown_10;
    long long unknown_18;
    bool unknown_20;
    Vector<int> unknown_24;
    signed char unknown_30;
    bool unknown_31;
    bool unknown_32;
};

MetatypeInfo::MetatypeInfo()
{
    unknown_00 = 0;
    unknown_08 = 0;
    unknown_0c = -1;
    unknown_18 = 0;
    unknown_10 = 43;
    unknown_30 = -1;
    unknown_31 = false;
    unknown_32 = false;
}

MetatypeInfo::~MetatypeInfo()
{
    delete[] unknown_08;
}

MetatypeInfo::MetatypeInfo(const MetatypeInfo &other)
    : unknown_00(other.unknown_00), unknown_04(other.unknown_04), unknown_08(other.unknown_08),
      unknown_0c(other.unknown_0c), unknown_10(other.unknown_10), unknown_18(other.unknown_18),
      unknown_20(other.unknown_20), unknown_24(other.unknown_24), unknown_30(other.unknown_30),
      unknown_31(other.unknown_31), unknown_32(other.unknown_32)
{
}
