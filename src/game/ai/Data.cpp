// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Behavior records of the script data. Adapted from gangstar-mv-decomp src/game/ai/BehaviorManager.cpp;
// Rio keeps the name in a GameString and reads the arrays without a range check.

// Keeps the readers independent of the inliner's budget for this file.
#define ALWAYS_INLINE inline __attribute__((always_inline))

class IStreamBase {
public:
    virtual ~IStreamBase();
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char* destination, unsigned long long size) = 0;
    virtual unsigned long long write(const unsigned char* source, unsigned long long size) = 0;
};

class StreamReader {
public:
    static bool readStringEx(IStreamBase* stream, char* text, unsigned long long length);
};

extern "C" void* memset(void* destination, int value, unsigned int size);

void CustomFree(void* pointer, int type);
void* CustomAlloc(unsigned int size, const char* file, int line, int type);
void operator delete[](void* pointer);

inline void* operator new[](unsigned int size, const char* file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int* value, int amount);

template <class T> class GameAllocator {
public:
    GameAllocator() {}
};

namespace std {

void throwLengthError(const char* message) __attribute__((noreturn));

template <class T> struct char_traits;

// Only the parts of the reference-counted libstdc++ string that this file uses.
template <class T, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep& empty() { return *reinterpret_cast<_Rep*>(&_S_empty_rep_storage); }

        T* text() { return reinterpret_cast<T*>(this + 1); }
        bool isLeaked() const { return references < 0; }
        bool isShared() const { return references > 0; }
        void setLeaked() { references = -1; }
        void setLengthAndSharable(unsigned int size)
        {
            references = 0;
            length = size;
            text()[size] = 0;
        }
        void dispose()
        {
            if (__builtin_expect(this != &empty(), false) && exchangeAndAdd(&references, -1) <= 0)
                CustomFree(this, 0);
        }
        void _M_dispose(const Allocator& allocator);
        T* _M_clone(const Allocator& allocator, unsigned int extra);
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    ~basic_string() { rep()->dispose(); }

    unsigned int size() const { return rep()->length; }
    unsigned int capacity() const { return rep()->capacity; }
    T* begin()
    {
        leak();
        return data;
    }
    void resize(unsigned int count) { resize(count, T()); }
    void resize(unsigned int count, T character)
    {
        const unsigned int oldSize = size();
        checkLength(oldSize, count, "basic_string::resize");
        if (oldSize < count)
            append(count - oldSize, character);
        else if (count < oldSize)
            _M_mutate(count, oldSize - count, 0);
    }
    basic_string& append(unsigned int count, T character)
    {
        if (count) {
            checkLength(0, count, "basic_string::append");
            const unsigned int length = count + size();
            if (length > capacity() || rep()->isShared())
                reserve(length);
            assign(data + size(), count, character);
            rep()->setLengthAndSharable(length);
        }
        return *this;
    }
    void reserve(unsigned int count)
    {
        if (count != capacity() || rep()->isShared()) {
            if (count < size())
                count = size();
            const Allocator allocator;
            T* copy = rep()->_M_clone(allocator, count - size());
            rep()->_M_dispose(allocator);
            data = copy;
        }
    }

private:
    static const unsigned int MAX_SIZE = ((static_cast<unsigned int>(-1) - sizeof(_Rep)) / sizeof(T) - 1) / 4;

    _Rep* rep() const { return &reinterpret_cast<_Rep*>(data)[-1]; }
    void checkLength(unsigned int removed, unsigned int added, const char* message) const
    {
        if (MAX_SIZE - (size() - removed) < added)
            throwLengthError(message);
    }
    static void assign(T* destination, unsigned int count, T character)
    {
        if (count == 1)
            *destination = character;
        else
            memset(destination, character, count);
    }
    void leak()
    {
        if (!rep()->isLeaked())
            leakHard();
    }
    void leakHard()
    {
        if (rep() == &_Rep::empty())
            return;
        if (rep()->isShared())
            _M_mutate(0, 0, 0);
        rep()->setLeaked();
    }
    void _M_mutate(unsigned int position, unsigned int oldLength, unsigned int newLength);

    T* data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace Endian {

template <class T> ALWAYS_INLINE void swapInline(T* value)
{
    int one = 1;
    if (*reinterpret_cast<char*>(&one) == 0) {
        unsigned char* first = reinterpret_cast<unsigned char*>(value);
        unsigned char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

}

template <class T> ALWAYS_INLINE void readRaw(IStreamBase* stream, T& value)
{
    stream->read(reinterpret_cast<unsigned char*>(&value), sizeof(value));
}

template <class T> ALWAYS_INLINE void readValue(IStreamBase* stream, T& value)
{
    readRaw(stream, value);
    Endian::swapInline(&value);
}

ALWAYS_INLINE void readString(IStreamBase* stream, GameString& value, unsigned int& length)
{
    readValue(stream, length);
    value.resize(length);
    StreamReader::readStringEx(stream, value.begin(), length);
}

#define BEHAVIOR_READ_FILE "../../data/build_data/pydata/strct/Behavior_pystruct_read.h"

namespace Data {

class BehaviorChild {
public:
    BehaviorChild() : items(0) {}
    virtual ~BehaviorChild() { delete[] items; }
    virtual void finalize();
    virtual void read(IStreamBase* stream);

private:
    int unknown_04;
    unsigned int count;
    int* items;
    int unknown_10;
    int unknown_14;
};

class IBehavior {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

private:
    int unknown_04;
    GameString name;
};

class Behavior : public IBehavior {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
    virtual ~Behavior();

private:
    unsigned int childCount;
    BehaviorChild* children;
    int unknown_14;
    unsigned int count_18;
    int* items_1c;
    unsigned int count_20;
    int* items_24;
    int unknown_28;
    int unknown_2c;
    int unknown_30;
};

void BehaviorChild::finalize()
{
    if (items) {
        delete[] items;
        items = 0;
        count = 0;
    }
}

void IBehavior::finalize()
{
}

Behavior::~Behavior()
{
    delete[] children;
    delete[] items_1c;
    delete[] items_24;
}

void Behavior::finalize()
{
    if (children) {
        delete[] children;
        children = 0;
        childCount = 0;
    }
    if (items_1c) {
        delete[] items_1c;
        items_1c = 0;
        count_18 = 0;
    }
    if (items_24) {
        delete[] items_24;
        items_24 = 0;
        count_20 = 0;
    }
}

void BehaviorChild::read(IStreamBase* stream)
{
    readValue(stream, unknown_04);
    readValue(stream, count);
    delete[] items;
    items = static_cast<int*>(CustomAlloc(count << 2, BEHAVIOR_READ_FILE, 21, 2));
    for (unsigned int i = 0; i < count; ++i) {
        readRaw(stream, items[i]);
        Endian::swapInline(&items[i]);
    }
    readValue(stream, unknown_10);
    readValue(stream, unknown_14);
}

void IBehavior::read(IStreamBase* stream)
{
    unsigned int nameLength;

    readValue(stream, unknown_04);
    readString(stream, name, nameLength);
}

void Behavior::read(IStreamBase* stream)
{
    IBehavior::read(stream);
    readValue(stream, childCount);
    delete[] children;
    children = new (BEHAVIOR_READ_FILE, 68, 2) BehaviorChild[childCount];
    for (unsigned int i = 0; i < childCount; ++i)
        children[i].read(stream);
    readValue(stream, unknown_14);
    readValue(stream, count_18);
    delete[] items_1c;
    items_1c = static_cast<int*>(CustomAlloc(count_18 << 2, BEHAVIOR_READ_FILE, 86, 2));
    for (unsigned int i = 0; i < count_18; ++i) {
        readRaw(stream, items_1c[i]);
        Endian::swapInline(&items_1c[i]);
    }
    readValue(stream, count_20);
    delete[] items_24;
    items_24 = static_cast<int*>(CustomAlloc(count_20 << 2, BEHAVIOR_READ_FILE, 101, 2));
    for (unsigned int i = 0; i < count_20; ++i) {
        readRaw(stream, items_24[i]);
        Endian::swapInline(&items_24[i]);
    }
    readValue(stream, unknown_28);
    readValue(stream, unknown_2c);
    readValue(stream, unknown_30);
}

}
