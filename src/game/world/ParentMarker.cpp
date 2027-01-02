// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Partial layouts; member names are inferred.
#include "LevelObject.h"
#include "GameObjectType.h"

void operator delete[](void *memory) throw();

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
    const GameString &operator[](size_t index) const { return start[index]; }
    void clear() { erase(start, finish); }
    GameString *erase(GameString *first, GameString *last)
    {
        if (last != finish)
            moveDown(last, finish, first);
        eraseAtEnd(first + (finish - last));
        return first;
    }
    void resize(size_t count, GameString value);

private:
    static void moveDown(GameString *item, GameString *last, GameString *target)
    {
        for (; item != last; ++item, ++target)
            target->assign(*item);
    }
    void eraseAtEnd(GameString *position)
    {
        destroy(position, finish);
        finish = position;
    }
};

}

inline void *operator new[](size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

inline glitch::core::quaternion operator*(const glitch::core::quaternion &left, const glitch::core::quaternion &right)
{
    return glitch::core::quaternion(right.W * left.X + left.W * right.X + right.Y * left.Z - right.Z * left.Y,
                                    right.W * left.Y + left.W * right.Y + right.Z * left.X - right.X * left.Z,
                                    right.W * left.Z + left.W * right.Z + right.X * left.Y - right.Y * left.X,
                                    right.W * left.W - right.X * left.X - right.Y * left.Y - right.Z * left.Z);
}

inline glitch::core::quaternion getInverse(const glitch::core::quaternion &rotation)
{
    return glitch::core::quaternion(-rotation.X, -rotation.Y, -rotation.Z, rotation.W);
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

}

class GameObjectManager {
public:
    void Add(LevelObject *object, int type);
    LevelObject *GetGameObjectByName(const char *name, bool unknown) const;
    void Remove(LevelObject *object);
    void enable(LevelObject *object);
    void disable(LevelObject *object, bool unknown);

    static GameObjectManager sGom;
};

inline glitch::core::vector3d<float> operator+(const glitch::core::vector3d<float> &left, const glitch::core::vector3d<float> &right)
{
    glitch::core::vector3d<float> result(left);
    result.X += right.X;
    result.Y += right.Y;
    result.Z += right.Z;
    return result;
}

// A marker that carries other objects along when it moves.
class ParentMarker : public Transformation {
public:
    ParentMarker(bool unknown);
    virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual void enable();
    virtual void disable();
    virtual ~ParentMarker() {}
    virtual void Release();
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::quaternion &value);
    virtual void moveTo(LevelObject *target);
    virtual void Load(const Structs::ParentMarker &data, glitch::collada::CColladaFactory *factory);

    static ParentMarker *New(bool unknown);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::ParentMarker &data, bool unknown);

    static const glf::Rtti sRtti;

private:
    // The place of a child as seen from the marker.
    struct ChildrenInfo {
        ChildrenInfo() : object(0), rotation(0, 0, 0, 1) {}

        LevelObject *object;
        glitch::core::vector3d<float> offset;
        glitch::core::quaternion rotation;
    };

    void setupChildren();

    enum { OBJECT_TYPE_3 = 3 };

    StringVector childNames;
    ChildrenInfo *children;
    int childCount;
    static GameObjectType::Enum sType;
};

ParentMarker *ParentMarker::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) ParentMarker(unknown);
}

LevelObject *ParentMarker::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::ParentMarker data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

LevelObject *ParentMarker::NewAndLoad(const Structs::ParentMarker &data, bool unknown)
{
    ParentMarker *object = New(unknown);
    object->Load(data, CLightFactory::getInstance());
    object->WarmUp();
    return object;
}

ParentMarker::ParentMarker(bool unknown) : Transformation(unknown), children(0), childCount(-1)
{
}

void ParentMarker::Release()
{
    delete[] children;
    children = 0;
    childNames.clear();
    LevelObject::Release();
}

void ParentMarker::enable()
{
    LevelObject::enable();
    for (int i = 0; i < childCount; ++i)
        GameObjectManager::sGom.enable(children[i].object);
}

void ParentMarker::disable()
{
    LevelObject::disable();
    for (int i = 0; i < childCount; ++i)
        GameObjectManager::sGom.disable(children[i].object, false);
    GameObjectManager::sGom.Remove(this);
    GameObjectManager::sGom.Add(this, OBJECT_TYPE_3);
}

void ParentMarker::moveTo(LevelObject *target)
{
    SetRotation(target->GetRotation());
    SetPosition(target->GetPosition());
}

void ParentMarker::SetPosition(const glitch::core::vector3d<float> &value)
{
    const glitch::core::vector3d<float> previous = GetPosition();
    const glitch::core::vector3d<float> offset(value.X - previous.X, value.Y - previous.Y, value.Z - previous.Z);
    Transformation::SetPosition(value);
    for (int i = 0; i < childCount; ++i) {
        LevelObject *child = children[i].object;
        child->SetPosition(offset + child->GetPosition());
    }
}

GameObjectType::Enum ParentMarker::sType = GameObjectType::PARENT_MARKER;
