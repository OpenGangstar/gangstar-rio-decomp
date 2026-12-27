// FLAGS: -O3 -fno-strict-aliasing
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
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *pointer) { CustomFree(pointer, 0); }
    void construct(T *pointer, const T &value) { new (pointer) T(value); }
};

// The parts of the GCC 4.4 vector used here.
namespace std {

template<class T> class Iterator {
public:
    Iterator(T *current) : current(current) {}
    T &operator*() const { return *current; }
    Iterator &operator++()
    {
        ++current;
        return *this;
    }
    bool operator!=(const Iterator &other) const { return current != other.current; }

private:
    T *current;
};

template<class T, class Allocator> class vector : private Allocator {
public:
    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    ~vector() { _M_deallocate(_M_start); }

    unsigned int size() const { return _M_finish - _M_start; }
    T *begin() { return _M_start; }
    T *end() { return _M_finish; }
    T &operator[](unsigned int index) { return _M_start[index]; }
    void clear() { _M_erase_at_end(_M_start); }

    void push_back(const T &value)
    {
        if (_M_finish != _M_end_of_storage) {
            this->construct(_M_finish, value);
            ++_M_finish;
        } else {
            _M_insert_aux(_M_finish, value);
        }
    }

    void resize(unsigned int count, T value = T())
    {
        if (count < size())
            _M_erase_at_end(_M_start + count);
        else
            _M_fill_insert(_M_finish, count - size(), value);
    }

private:
    unsigned int _M_check_len(unsigned int count, const char *message) const;

    T *_M_allocate(unsigned int count) { return count != 0 ? this->allocate(count) : 0; }
    void _M_deallocate(T *pointer)
    {
        if (pointer)
            this->deallocate(pointer);
    }
    void _M_erase_at_end(T *position) { _M_finish = position; }

    T *_M_move(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            this->construct(result, *first);
        return result;
    }

    void _M_fill(T *first, unsigned int count, const T &value)
    {
        for (; count > 0; --count, ++first)
            this->construct(first, value);
    }

    void _M_insert_aux(T *position, const T &value)
    {
        if (_M_finish != _M_end_of_storage) {
            this->construct(_M_finish, *(_M_finish - 1));
            ++_M_finish;
            T copy = value;
            for (T *last = _M_finish - 2; last != position; --last)
                *last = *(last - 1);
            *position = copy;
        } else {
            const unsigned int length = _M_check_len(1, "vector::_M_insert_aux");
            const unsigned int before = position - _M_start;
            T *start = _M_allocate(length);
            this->construct(start + before, value);
            T *finish = _M_move(_M_start, position, start);
            ++finish;
            finish = _M_move(position, _M_finish, finish);
            _M_deallocate(_M_start);
            _M_start = start;
            _M_finish = finish;
            _M_end_of_storage = start + length;
        }
    }

    void _M_fill_insert(T *position, unsigned int count, const T &value)
    {
        if (count == 0)
            return;
        if (static_cast<unsigned int>(_M_end_of_storage - _M_finish) >= count) {
            // Only insertion at the end is needed here.
            T copy = value;
            _M_fill(_M_finish, count, copy);
            _M_finish += count;
        } else {
            const unsigned int length = _M_check_len(count, "vector::_M_fill_insert");
            const unsigned int before = position - _M_start;
            T *start = _M_allocate(length);
            _M_fill(start + before, count, value);
            T *finish = _M_move(_M_start, position, start);
            finish += count;
            finish = _M_move(position, _M_finish, finish);
            _M_deallocate(_M_start);
            _M_start = start;
            _M_finish = finish;
            _M_end_of_storage = start + length;
        }
    }

    T *_M_start;
    T *_M_finish;
    T *_M_end_of_storage;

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

EnvZoneMgr *EnvZoneMgr::Get()
{
    return gEnvZoneMgr;
}

EnvZoneMgr::EnvZoneMgr()
    : lastPosition(0.0f, 0.0f, 0.0f)
{
    gEnvZoneMgr = this;
    Reset();
    gEnvZoneTweaks = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/EnvZone.cpp", 255, 1) EnvZoneTweak();
    night = false;
    lights = ConstructScene("rio_lights.bdae", true, CLightFactory::getInstance());
}

EnvZoneMgr::~EnvZoneMgr()
{
    delete gEnvZoneTweaks;
    gEnvZoneTweaks = 0;
    gEnvZoneMgr = 0;
}

void EnvZoneMgr::Reset()
{
    ambientZone = 0;
    currentZone = 0;
    zones.clear();
}

// Finds the zone that contains the player and crossfades to its sound and colours.
void EnvZoneMgr::Update(int, const glitch::core::vector3d<float> &position)
{
    const float dx = position.X - lastPosition.X;
    const float dy = position.Y - lastPosition.Y;
    const float dz = position.Z - lastPosition.Z;
    const float moved = sqrtf(dx * dx + dy * dy + dz * dz);
    lastPosition = position;

    EnvZone *zone = 0;
    if (!ambientZone || !ambientZone->Contains(position)) {
        typedef std::Iterator<EnvZone *> Iterator;
        for (Iterator it = zones.begin(); it != Iterator(zones.end()); ++it) {
            EnvZone *candidate = *it;
            if (candidate->Contains(position)) {
                zone = candidate;
                break;
            }
        }
    }
    if (!zone && (!ambientZone || !ambientZone->Contains(position)))
        zone = GetZone("EnvZoneDefault");

    DayTime *dayTime = DayTime::Get();
    const float time = dayTime->getTime();
    const bool isNight = time >= gEnvZoneNightStart || time < gEnvZoneDayStart;

    if (zone && ambientZone != zone) {
        transitionTime = gEnvZoneTransitionTime;
        if (moved > 500.0f)
            transitionTime = 1;
        if (ambientZone)
            oldVolume = SoundManager::getInstance()->getVolume(ambientZone->emitter);
        else
            oldVolume = 0.0f;
        if (currentZone && !(currentZone->ambientSound == ambientZone->ambientSound))
            currentZone->Deactivate(0);
        currentZone = ambientZone;
        ambientZone = zone;
        if (currentZone) {
            if ((!isNight && currentZone->daySound == zone->daySound)
                || (isNight && currentZone->nightSound == zone->nightSound)) {
                ambientZone->emitter = currentZone->emitter;
                ambientZone->ambientSound = currentZone->ambientSound;
            }
        }
        if (ambientZone) {
            if (SoundManager::getInstance()->isSoundPlaying(ambientZone->emitter))
                newVolume = SoundManager::getInstance()->getVolume(ambientZone->emitter);
            else
                newVolume = 0.0f;
            ambientZone->Activate(transitionTime, true);
            dayTime->SetLightInfo(lights.get(), ambientZone->getLightZone(gPhonePerf->usesDetailedLights));
        }
    }

    float otherVolume = 0.0f;
    float volume = 1.0f;
    if (currentZone) {
        const glitch::core::vector3d<float> closest(
            glitch::core::clamp(position.X, currentZone->minimum.X, currentZone->maximum.X),
            glitch::core::clamp(position.Y, currentZone->minimum.Y, currentZone->maximum.Y),
            glitch::core::clamp(position.Z, currentZone->minimum.Z, currentZone->maximum.Z));
        const float x = closest.X - position.X;
        const float y = closest.Y - position.Y;
        const float z = closest.Z - position.Z;
        const float distance = sqrtf(x * x + y * y + z * z);
        if (distance < 3000.0f) {
            volume = newVolume + (1.0f - newVolume) * (distance / 3000.0f);
            otherVolume = oldVolume + oldVolume * (-distance / 3000.0f);
        } else {
            if (!(currentZone->ambientSound == ambientZone->ambientSound))
                currentZone->Deactivate(0);
            currentZone = 0;
        }
    }

    if (ambientZone) {
        if (GS3DStuff::isStreaming()) {
            ambientZone->Deactivate(0);
        } else if (!SoundManager::getInstance()->isSoundPlaying(ambientZone->emitter)
                   && !SoundManager::getInstance()->IsSoundPaused(ambientZone->emitter) && Player::s_player
                   && (!Player::s_player->getVehicle()
                       || (Player::s_player->getVehicle() && Player::s_player->getVehicle()->unknown_1a8))) {
            ambientZone->Activate(0, false);
        }
        glitch::video::SColor ambient;
        glitch::video::SColor fog;
        glitch::video::SColor light;
        ambientZone->Mix(currentZone, otherVolume, volume, ambient, fog, light);
        if (night != isNight) {
            night = isNight;
            ambientZone->SwitchAmbientSound(isNight);
        }
    }
}

void EnvZoneMgr::StartAmbientSound()
{
    if (ambientZone)
        ambientZone->Activate(4000, false);
}

void EnvZoneMgr::StopAmbientSounds()
{
    if (currentZone)
        currentZone->Deactivate(0);
    if (ambientZone)
        ambientZone->Deactivate(0);
}

EnvZone *EnvZoneMgr::GetZone(const char *name)
{
    const unsigned int count = zones.size();
    for (unsigned int i = 0; i < count; ++i) {
        EnvZone *zone = zones[i];
        if (strstr(zone->name, name))
            return zone;
    }
    return 0;
}
