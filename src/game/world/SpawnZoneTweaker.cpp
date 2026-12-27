// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount);
}

void CustomFree(void *pointer, int pool);

template <class T> class GameAllocator {
public:
    static void deallocate(void *pointer) { CustomFree(pointer, 0); }
};

namespace std {
template <class T> struct char_traits;

template <class T> class allocator {
public:
    static void deallocate(void *pointer) { operator delete(pointer); }
};

template <class T> inline const T &min(const T &left, const T &right)
{
    if (right < left)
        return right;
    return left;
}

// The reference-counted string of libstdc++, reduced to what this file needs.
template <class T, class Traits, class Allocator> class basic_string {
public:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int referenceCount;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        void _M_destroy(const Allocator &) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                if (__gnu_cxx::__exchange_and_add(&referenceCount, -1) <= 0)
                    _M_destroy(allocator);
        }
        T *data() { return reinterpret_cast<T *>(this + 1); }
    };

    basic_string() : pointer(_Rep::_S_empty_rep().data()) {}
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }
    basic_string &operator=(const basic_string &other) { return assign(other); }
    basic_string &operator=(const T *text) { return assign(text, __builtin_strlen(text)); }
    basic_string &assign(const basic_string &other);
    basic_string &assign(const T *text, unsigned int length);
    const T *data() const { return pointer; }
    const T *c_str() const { return pointer; }
    unsigned int size() const { return rep()->length; }
    bool empty() const { return size() == 0; }
    int compare(const T *text) const
    {
        const unsigned int size = this->size();
        const unsigned int otherSize = __builtin_strlen(text);
        const unsigned int length = min(size, otherSize);
        int result = __builtin_memcmp(pointer, text, length);
        if (!result)
            result = size - otherSize;
        return result;
    }
    int compare(const basic_string &other) const
    {
        const unsigned int size = this->size();
        const unsigned int otherSize = other.size();
        const unsigned int length = min(size, otherSize);
        int result = __builtin_memcmp(pointer, other.pointer, length);
        if (!result)
            result = size - otherSize;
        return result;
    }

private:
    _Rep *rep() const { return reinterpret_cast<_Rep *>(pointer) - 1; }

    T *pointer;
};

template <class T, class Traits, class Allocator>
inline void basic_string<T, Traits, Allocator>::_Rep::_M_destroy(const Allocator &) throw()
{
    Allocator::deallocate(this);
}

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const basic_string<T, Traits, Allocator> &right)
{
    return left.compare(right) == 0;
}

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const T *right)
{
    return left.compare(right) == 0;
}

template <class T, class Traits, class Allocator>
inline bool operator!=(const basic_string<T, Traits, Allocator> &left, const T *right)
{
    return left.compare(right) != 0;
}

typedef basic_string<char, char_traits<char>, allocator<char> > string;
template <> int string::compare(const char *text) const;
template <> void string::_Rep::_M_destroy(const allocator<char> &) throw();

template <class T> inline void destroy(T *element, T *end)
{
    for (; element != end; ++element)
        element->~T();
}

template <class T, class Allocator> class vector_base {
public:
    vector_base() : first(0), last(0), capacityEnd(0) {}
    ~vector_base() { release(first, capacityEnd - first); }

protected:
    void release(T *storage, unsigned int)
    {
        if (storage)
            Allocator::deallocate(storage);
    }

    T *first;
    T *last;
    T *capacityEnd;
};

template <class T, class Allocator = allocator<T> > class vector : protected vector_base<T, Allocator> {
public:
    ~vector() { destroy(this->first, this->last); }
    unsigned int size() const { return this->last - this->first; }
    bool empty() const { return this->first == this->last; }
    T &operator[](unsigned int index) { return this->first[index]; }
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch { namespace video {
struct SColor;
} }

namespace glf { namespace debugger {
class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;

private:
    unsigned char unknown_04[60];

protected:
    std::string instanceName;
    unsigned char unknown_44[16];
};
} }

namespace glitch { namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(void *instance) : instance(instance) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, int &value);
    void registerVariable(const char *name, float &value);
    void registerVariable(const char *name, std::string &value);
    void registerVariable(const char *name, video::SColor &value);

    void *instance;
};
} }

class SpawnZone {
public:
    unsigned char unknown_00[228];
    bool active;
};

class SpawnMgr {
public:
    void GetAllSpawnZones(std::vector<SpawnZone *, GameAllocator<SpawnZone *> > &zones);
};

extern int gSelectedSpawnZoneIndex;

class SpawnZoneTweaker : public glitch::debugger::CTweakable {
public:
    __attribute__((used)) virtual ~SpawnZoneTweaker() {}
    virtual void onSetValue(const std::string &name);

private:
    SpawnMgr *manager;
    std::string zoneNames;  // name inferred
};

void SpawnZoneTweaker::onSetValue(const std::string &name)
{
    if (name == "Desactivate all zones") {
        std::vector<SpawnZone *, GameAllocator<SpawnZone *> > zones;
        manager->GetAllSpawnZones(zones);
        for (int i = 0; static_cast<unsigned int>(i) < zones.size(); ++i)
            zones[i]->active = false;
    } else if (name == "Activate all zones") {
        std::vector<SpawnZone *, GameAllocator<SpawnZone *> > zones;
        manager->GetAllSpawnZones(zones);
        for (int i = 0; static_cast<unsigned int>(i) < zones.size(); ++i)
            zones[i]->active = true;
    } else if (name == "Desactivate this zone") {
        std::vector<SpawnZone *, GameAllocator<SpawnZone *> > zones;
        manager->GetAllSpawnZones(zones);
        zones[gSelectedSpawnZoneIndex]->active = false;
    } else if (name == "Activate this zone") {
        std::vector<SpawnZone *, GameAllocator<SpawnZone *> > zones;
        manager->GetAllSpawnZones(zones);
        zones[gSelectedSpawnZoneIndex]->active = true;
    }
}
