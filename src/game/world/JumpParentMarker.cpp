// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layouts; member names are inferred.
#include "LevelObject.h"
#include "GameObjectType.h"

void *operator new[](size_t size, const char *file, int line, int category);
inline void *operator new[](size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace std {

template <typename Char, typename Traits, typename Alloc>
__attribute__((always_inline)) inline void basic_string<Char, Traits, Alloc>::_Rep::_M_dispose(const Alloc &)
{
    if (__builtin_expect(this != &empty(), false))
        if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
            CustomFree(this, 0);
}

// The shared vector does not destroy its elements; this one does. As in libstdc++,
// a base class owns the storage.
class StringStorage {
public:
    StringStorage() : start(0), finish(0), endOfStorage(0) {}
    ~StringStorage() { release(start, endOfStorage - start); }

protected:
    static void release(GameString *strings, size_t count)
    {
        if (strings)
            deallocate(strings, count);
    }
    static void deallocate(GameString *strings, size_t) { CustomFree(strings, 0); }
    static void destroy(GameString *item, GameString *last)
    {
        for (; item != last; ++item)
            item->~GameString();
    }

    GameString *start;
    GameString *finish;
    GameString *endOfStorage;
};

template <>
class vector<GameString, GameAllocator<GameString> > : private StringStorage {
public:
    ~vector() { destroy(start, finish); }

    size_t size() const { return finish - start; }
    GameString &operator[](size_t index) { return start[index]; }
    void clear() { eraseAtEnd(start); }
    void resize(size_t count, GameString value);

private:
    void eraseAtEnd(GameString *position)
    {
        destroy(position, finish);
        finish = position;
    }
};

}

typedef std::vector<GameString, GameAllocator<GameString> > StringVector;

// Retail expands this function at every use in this file.
__attribute__((always_inline)) inline CLightFactory *CLightFactory::getInstance()
{
    static CLightFactory sLightFactory(false);
    return &sLightFactory;
}

class DataStream {
public:
    int ReadInt();
    void ReadString(GameString &text);
};

namespace Structs {

struct ParentMarker : GameObjectBasic {
    void Read(DataStream &stream)
    {
        GameObjectBasic::Read(stream);
        children.resize(stream.ReadInt(), GameString());
        for (int i = 0; static_cast<unsigned int>(i) < children.size(); ++i)
            stream.ReadString(children[i]);
    }

    StringVector children;
};

struct JumpParentMarker : ParentMarker {
    void Read(DataStream &stream)
    {
        ParentMarker::Read(stream);
        maximumX = stream.ReadInt();
        maximumY = stream.ReadInt();
        maximumZ = stream.ReadInt();
        minimumX = stream.ReadInt();
        minimumY = stream.ReadInt();
        minimumZ = stream.ReadInt();
    }

    int maximumX;
    int maximumY;
    int maximumZ;
    int minimumX;
    int minimumY;
    int minimumZ;
};

}

class GameObjectManager {
public:
    LevelObject *GetFirst(int type) const;
    void Add(LevelObject *object, int type);
    void Remove(LevelObject *object);

    static GameObjectManager sGom;
};

class ParentMarker : public Transformation {
public:
    ParentMarker(bool unknown);
    virtual const glf::Rtti *GetRtti() const;
    virtual void enable();
    virtual void disable();
    virtual ~ParentMarker() {}
    virtual void Release();
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::quaternion &value);
    virtual void moveTo(LevelObject *target);
    virtual void Load(const Structs::ParentMarker &data, glitch::collada::CColladaFactory *factory);

protected:
    StringVector childNames;
    int unknown_94;
    int childCount;
};

extern int g_JumpCount;
extern bool *g_isJumpCompleted;

class JumpParentMarker : public ParentMarker {
public:
    JumpParentMarker(bool unknown);
    __attribute__((used)) virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    __attribute__((used)) virtual ~JumpParentMarker() {}
    virtual bool IsVisible() const;
    virtual void Update(int time);
    virtual void Load(const Structs::JumpParentMarker &data, glitch::collada::CColladaFactory *factory);

    static JumpParentMarker *New(bool unknown);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::JumpParentMarker &data, bool unknown);
    static void Init();
    void setupChildren();

    static const glf::Rtti sRtti;

private:
    enum { METATYPE = 291 };

    glitch::core::vector3d<float> minimum;
    glitch::core::vector3d<float> maximum;
    int unknown_b4;
    static GameObjectType::Enum sType;
    static int s_running;
};


// Prepares every jump marker of the level and counts those that have children.
void JumpParentMarker::Init()
{
    g_JumpCount = 0;
    JumpParentMarker *next = static_cast<JumpParentMarker *>(GameObjectManager::sGom.GetFirst(2));
    while (next) {
        JumpParentMarker *marker = next;
        next = reinterpret_cast<JumpParentMarker *>(marker->unknown_14);
        if (marker->metatype == METATYPE) {
            marker->setupChildren();
            GameObjectManager::sGom.Remove(marker);
            GameObjectManager::sGom.Add(marker, 0);
            if (marker->childCount > 0)
                ++g_JumpCount;
        }
    }

    g_isJumpCompleted =
        new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/ParentMarker.cpp", 193, 2) bool[g_JumpCount];
    for (int i = 0; i < g_JumpCount; ++i)
        g_isJumpCompleted[i] = false;
}

JumpParentMarker *JumpParentMarker::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) JumpParentMarker(unknown);
}

LevelObject *JumpParentMarker::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::JumpParentMarker data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

LevelObject *JumpParentMarker::NewAndLoad(const Structs::JumpParentMarker &data, bool unknown)
{
    JumpParentMarker *object = New(unknown);
    object->Load(data, CLightFactory::getInstance());
    object->WarmUp();
    return object;
}

JumpParentMarker::JumpParentMarker(bool unknown)
    : ParentMarker(unknown),
      minimum(3.4028234663852886e+38f, 3.4028234663852886e+38f, 3.4028234663852886e+38f),
      maximum(-3.4028234663852886e+38f, -3.4028234663852886e+38f, -3.4028234663852886e+38f),
      unknown_b4(-1)
{
}

void JumpParentMarker::Load(const Structs::JumpParentMarker &data, glitch::collada::CColladaFactory *)
{
    ParentMarker::Load(data, CLightFactory::getInstance());
    const glitch::core::vector3d<float> low(data.minimumX, data.minimumY, data.minimumZ);
    const glitch::core::vector3d<float> high(data.maximumX, data.maximumY, data.maximumZ);
    minimum = low;
    maximum = high;
}

bool JumpParentMarker::IsVisible() const { return true; }

GameObjectType::Enum JumpParentMarker::sType = GameObjectType::PARENT_MARKER;

int JumpParentMarker::s_running = -1;
