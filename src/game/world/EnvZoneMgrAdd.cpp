// FLAGS: -O3 -fno-strict-aliasing -fno-tree-copy-prop
// Without the flag -fno-tree-copy-prop, GCC computes an end pointer again in vector::_M_insert_aux.
// The flag is a means to reproduce the bytes, not evidence of the retail command line.
// Adapted from gangstar-mv-decomp src/game/world/EnvZone.cpp. Rio keeps the zone sounds as
// names, crossfades them by distance and passes the light data to DayTime.

extern "C" char *strstr(const char *text, const char *part);
extern "C" float sqrtf(float value);
void *CustomAlloc(unsigned int size, const char *file, int line, int type);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int type);

inline void *operator new(unsigned int, void *place) throw() { return place; }

template<class T> class GameAllocator {
public:
    T *allocate(unsigned int count, const void * = 0) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *pointer, unsigned int) { CustomFree(pointer, 0); }
    void construct(T *pointer, const T &value) { new (pointer) T(value); }
    void destroy(T *pointer) { pointer->~T(); }
};

// The parts of the libstdc++ vector that this file uses, in the shape of GCC 4.4's headers.
// Functions that are only declared stay out of line in the game.
namespace __gnu_cxx {

template <typename Iterator, typename Container>
class __normal_iterator {
public:
    typedef int difference_type;

    explicit __normal_iterator(const Iterator &pointer) : current(pointer) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
inline typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b)
{
    return a.base() - b.base();
}

}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn)); // Unnamed in retail.

template <typename T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

template <typename From, typename To>
To copy_backward(From first, From last, To result);

template <typename Iterator, typename Alloc>
inline void _Destroy(Iterator, Iterator, Alloc &)
{
}

template <typename From, typename To, typename T>
inline To __uninitialized_copy_a(From first, From last, To result, GameAllocator<T> &allocator)
{
    To current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <typename From, typename To, typename Alloc>
inline To __uninitialized_move_a(From first, From last, To result, Alloc &allocator)
{
    return __uninitialized_copy_a(first, last, result, allocator);
}

template <typename T, typename Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : Alloc(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}

        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&_M_impl); }
    T *_M_allocate(unsigned int count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, unsigned int count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <typename T, typename Alloc>
class vector : protected _Vector_base<T, Alloc> {
    typedef _Vector_base<T, Alloc> _Base;
    using _Base::_M_allocate;
    using _Base::_M_impl;
    using _Base::_M_get_Tp_allocator;

public:
    typedef unsigned int size_type;
    typedef T *pointer;
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(_M_impl._M_start); }
    iterator end() { return iterator(_M_impl._M_finish); }
    size_type size() const { return size_type(_M_impl._M_finish - _M_impl._M_start); }
    size_type max_size() const { return size_type(-1) / sizeof(T); }

    void push_back(const T &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            _M_impl.construct(_M_impl._M_finish, value);
            ++_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    size_type _M_check_len(size_type count, const char *caller) const;

    void _M_insert_aux(iterator position, const T &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            _M_impl.construct(_M_impl._M_finish, *(_M_impl._M_finish - 1));
            ++_M_impl._M_finish;
            T copied = value;
            std::copy_backward(position.base(), _M_impl._M_finish - 2, _M_impl._M_finish - 1);
            *position = copied;
        } else {
            const size_type length = _M_check_len(size_type(1), "vector::_M_insert_aux");
            const size_type elements_before = position - begin();
            pointer new_start(_M_allocate(length));
            pointer new_finish(new_start);
            _M_impl.construct(new_start + elements_before, value);
            new_finish = 0;
            new_finish = std::__uninitialized_move_a(_M_impl._M_start, position.base(), new_start,
                                                     _M_get_Tp_allocator());
            ++new_finish;
            new_finish = std::__uninitialized_move_a(position.base(), _M_impl._M_finish, new_finish,
                                                     _M_get_Tp_allocator());
            std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator());
            _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
            _M_impl._M_start = new_start;
            _M_impl._M_finish = new_finish;
            _M_impl._M_end_of_storage = new_start + length;
        }
    }

};

}

namespace std {

template<class T> struct char_traits;

template<class T, class Traits, class Allocator> class basic_string {
public:
    basic_string &operator=(const basic_string &other);
    int compare(const basic_string &other) const;

private:
    T *data;
};

template<class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left,
                       const basic_string<T, Traits, Allocator> &right)
{
    return left.compare(right) == 0;
}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {

class IReferenceCounted;

void intrusive_ptr_release(const IReferenceCounted *object);

class IReferenceCounted {
    virtual void slot_00();

    int referenceCount;
};

namespace core {

template<class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X;
    T Y;
    T Z;
};

template<class T> inline const T &min_(const T &left, const T &right)
{
    return left < right ? left : right;
}

template<class T> inline const T &max_(const T &left, const T &right)
{
    return left < right ? right : left;
}

template<class T> inline const T &clamp(const T &value, const T &low, const T &high)
{
    return min_(max_(value, low), high);
}

}

namespace video {

struct SColor {
    SColor() {}

    unsigned char red;
    unsigned char green;
    unsigned char blue;
    unsigned char alpha;
};

}

namespace scene {

class ISceneNode : public virtual IReferenceCounted {
};

}

namespace collada {

class CColladaFactory {
};

}

}

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr()
    {
        if (px)
            glitch::intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other);

    T *get() const { return px; }

private:
    T *px;
};

}

boost::intrusive_ptr<glitch::scene::ISceneNode> ConstructScene(const char *filename, bool cached,
                                                               glitch::collada::CColladaFactory *factory);

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    static CLightFactory *getInstance();
};

namespace vox {

class EmitterHandle {
public:
    EmitterHandle &operator=(const EmitterHandle &other);

private:
    unsigned char unknown_00[40];
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    float getVolume(vox::EmitterHandle &emitter);
    bool isSoundPlaying(vox::EmitterHandle &emitter);
    bool IsSoundPaused(vox::EmitterHandle &emitter);
};

class LightZoneInfo;

class DayTime {
public:
    static DayTime *Get();
    float getTime() const;
    void SetLightInfo(glitch::scene::ISceneNode *lights, LightZoneInfo *info);
};

class GS3DStuff {
public:
    static bool isStreaming();
};

struct PhonePerf {
    unsigned char unknown_00[269];
    bool usesDetailedLights; // name inferred
};

extern PhonePerf *gPhonePerf;

class LevelObject {
public:
    unsigned char unknown_00[424];
    bool unknown_1a8;
};

class Player {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0();
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual LevelObject *getVehicle();

    static Player *s_player;
};

class EnvZone {
public:
    bool Contains(const glitch::core::vector3d<float> &position);
    void Activate(int fadeTime, bool checkPlayer);
    void Deactivate(int fadeTime);
    void Mix(EnvZone *other, float otherVolume, float volume, glitch::video::SColor &ambient,
             glitch::video::SColor &fog, glitch::video::SColor &light);
    void SwitchAmbientSound(bool night);
    LightZoneInfo *getLightZone(bool detailed) const;

unsigned char unknown_00[48];
const char *name;;
unsigned char unknown_34[84];
glitch::core::vector3d<float> minimum;;
glitch::core::vector3d<float> maximum;;
unsigned char unknown_a0[12];
GameString daySound;;
GameString nightSound;;
GameString ambientSound;;
vox::EmitterHandle emitter;;
};

class EnvZoneTweak {
public:
    EnvZoneTweak();
    virtual ~EnvZoneTweak();

private:
    unsigned char unknown_04[84];
};

class EnvZoneMgr {
public:
    EnvZoneMgr();
    ~EnvZoneMgr();

    static EnvZoneMgr *Get();
    void Reset();
    void Update(int elapsed, const glitch::core::vector3d<float> &position);
    void StartAmbientSound();
    void StopAmbientSounds();
    EnvZone *GetZone(const char *name);
    void Add(EnvZone *zone);
    void Remove(EnvZone *zone);

private:
    EnvZone *currentZone;
    EnvZone *ambientZone;
    int unknown_08;
    int transitionTime;
    bool night;
    float oldVolume;
    float newVolume;
    boost::intrusive_ptr<glitch::scene::ISceneNode> lights;
    std::vector<EnvZone *, GameAllocator<EnvZone *> > zones;
    glitch::core::vector3d<float> lastPosition;
};

extern EnvZoneMgr *gEnvZoneMgr;
extern EnvZoneTweak *gEnvZoneTweaks;
extern int gEnvZoneTransitionTime;
extern float gEnvZoneNightStart;
extern float gEnvZoneDayStart;

// Not matching: 320 bytes instead of 316; GCC recomputes the insert position from the first
// copy loop (one add), where retail keeps the original value.
void EnvZoneMgr::Add(EnvZone *zone)
{
    zones.push_back(zone);
}

