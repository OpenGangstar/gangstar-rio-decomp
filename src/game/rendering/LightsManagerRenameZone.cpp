// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=1 --param inline-unit-growth=33
//
// LightsManager::renameLightZone. The inlining limits are fitted: they decide which releases of a string are calls.

#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_ASSIGN
#define GAME_VECTOR_GROWTH
#include "../core/LibraryContainers.h"

void operator delete(void *memory) throw();
void *operator new(size_t size);

namespace std {
template <class T> class allocator {
public:
    template <class U> struct rebind { typedef allocator<U> other; };
    allocator() throw() {}
    allocator(const allocator &) throw() {}
    template <class U> allocator(const allocator<U> &) throw() {}
    ~allocator() throw() {}
    size_t max_size() const throw() { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(operator new(count * sizeof(T))); }
    void construct(T *place, const T &value) { ::new (place) T(value); }
    void destroy(T *object) { object->~T(); }
    void deallocate(T *memory, size_t) { operator delete(memory); }
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

// Partial: unknown_08 holds the groups and the lights.
class LightZoneInfo {
public:
    LightZoneInfo();
    LightZoneInfo(const LightZoneInfo &other);
    ~LightZoneInfo();

    int unknown_00;
    GameString name;
    unsigned char unknown_08[28];
    bool deleted;
};

typedef std::vector<LightZoneInfo, std::allocator<LightZoneInfo> > ZoneList;


// Retail calls these two copies.
namespace std {
template <> LightZoneInfo *_Vector_base<LightZoneInfo, allocator<LightZoneInfo> >::_M_allocate(size_t count);
template <> size_t ZoneList::_M_check_len(size_t count, const char *message) const;
}

class LightsManager {
public:
    void createNewLightZone(std::string name);
    void renameLightZone(int index, std::string name);

private:
    ZoneList zones;
    bool unknown_0c;
    float unknown_10;
};

// createNewLightZone is defined in LightsManagerCreateZone.cpp and matches there. Its body stands before
// renameLightZone in retail too; here it is not emitted (gnu_inline). As a second user of the string helpers it
// fixes the point at which GCC stops expanding them.
extern inline __attribute__((gnu_inline, used)) void LightsManager::createNewLightZone(std::string name)
{
    GameString newName(name.data());
    if (newName.size() == 0) {
        glf::Console::Println("Zone Name is empty, make sure to press \"enter\" on the name field before pressing the create button\n");
        return;
    }
    for (int i = 0; zones.size() > static_cast<unsigned int>(i); ++i) {
        if (zones[i].name == newName) {
            glf::Console::Println("Zone Name is a duplicate, Light Zone not Created!\n");
            return;
        }
    }
    const unsigned int count = zones.size();
    zones.push_back(LightZoneInfo());
    zones[count].name = newName;
    zones[count].deleted = false;
}

void LightsManager::renameLightZone(int index, std::string name)
{
    GameString newName(name.data());
    if (newName.size() == 0) {
        glf::Console::Println("Zone Name is empty, make sure to press \"enter\" on the name field before pressing the rename button\n");
        return;
    }
    for (int i = 0; zones.size() > static_cast<unsigned int>(i); ++i) {
        if (zones[i].name == newName) {
            glf::Console::Println("Zone Name is a duplicate, Light Zone not Renamed!\n");
            return;
        }
    }
    zones[index].name = newName;
}
