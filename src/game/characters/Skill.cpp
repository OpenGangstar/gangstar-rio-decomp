// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; member names are inferred.
#include <stddef.h>

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int unknown);
void operator delete(void *memory) throw();
inline void *operator new(size_t, void *place) throw() { return place; }

namespace __gnu_cxx {
void __atomic_add(volatile int *value, int amount);
}

namespace std {

template <typename T>
class allocator {
public:
    allocator() {}
    allocator(const allocator &) {}
    ~allocator() {}
};

template <typename T>
struct char_traits;

// Partial copy-on-write string: only the parts that are used here.
template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];
        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        Char *text() { return reinterpret_cast<Char *>(this + 1); }
        Char *_M_clone(const Alloc &allocator, size_t extra);
        Char *_M_refcopy()
        {
            if (__builtin_expect(this != &empty(), false))
                __gnu_cxx::__atomic_add(&references, 1);
            return text();
        }
        Char *_M_grab(const Alloc &allocator, const Alloc &)
        {
            return references >= 0 ? _M_refcopy() : _M_clone(allocator, 0);
        }
        void _M_dispose(const Alloc &allocator);
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Alloc(), Alloc())) {}
    ~basic_string() { rep()->_M_dispose(Alloc()); }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    Char *data;
};

template <typename T, typename Alloc>
class _Vector_base : private Alloc {
protected:
    _Vector_base() : start(0), finish(0), endOfStorage(0) {}
    explicit _Vector_base(size_t count) : start(0), finish(0), endOfStorage(0)
    {
        start = count ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
        finish = start;
        endOfStorage = start + count;
    }
    ~_Vector_base()
    {
        if (start)
            CustomFree(start, 0);
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

template <typename T, typename Alloc>
class vector : private _Vector_base<T, Alloc> {
    typedef _Vector_base<T, Alloc> Base;

public:
    vector() {}
    vector(const vector &other) : Base(other.finish - other.start)
    {
        T *place = this->start;
        for (const T *item = other.start, *last = other.finish; item != last; ++item, ++place)
            new (place) T(*item);
        this->finish = place;
    }
};

}

template <typename T>
class GameAllocator : public std::allocator<T> {
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

// Retail sets the virtual table after these members, so they belong to a base without one.
struct SkillData {
    int level;
    std::vector<int, GameAllocator<int> > unknown_08;
    std::vector<int, GameAllocator<int> > unknown_14;
    GameString name; // Name inferred.
};

class Skill : public SkillData {
public:
    Skill();
    Skill(const Skill &other);
    bool UpgradeSkill();
    void Reset();

    virtual void ApplySkillParameters();
    virtual void SpecificPostUpgrade();
    virtual void SpecificPostDowngrade();
};

Skill::Skill() {}

Skill::Skill(const Skill &other) : SkillData(other) {}

bool Skill::UpgradeSkill()
{
    if (level >= 15)
        return false;
    ++level;
    ApplySkillParameters();
    SpecificPostUpgrade();
    return true;
}

void Skill::ApplySkillParameters() {}

void Skill::SpecificPostUpgrade() {}

void Skill::SpecificPostDowngrade() {}

void Skill::Reset()
{
    const int count = level;
    for (int i = 0; i < count; ++i) {
        if (level > 0) {
            --level;
            ApplySkillParameters();
            SpecificPostDowngrade();
        }
    }
}
