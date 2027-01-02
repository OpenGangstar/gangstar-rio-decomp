// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction of the same class. Partial layouts;
// member names are inferred.
#include "LevelObject.h"
#include "GameObjectType.h"

class b2World;

void DestroyBody(b2World *world, b2Body *&body, bool unknown);

class PhysicAttributes {
public:
    static b2World *s_world;
};

class CoverObject : public LevelObject {
public:
    CoverObject(bool unknown);
    virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual ~CoverObject() {}
    virtual void Release();

    static CoverObject *New(bool unknown);
    static LevelObject *NewAndLoad(DataStream &stream, bool unknown);
    static LevelObject *NewAndLoad(const Structs::CoverObject &data, bool unknown);
    void Load(const Structs::CoverObject &data);

    static const glf::Rtti sRtti;

private:
    b2Body *body;
    static GameObjectType::Enum sType;
};

CoverObject *CoverObject::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) CoverObject(unknown);
}

LevelObject *CoverObject::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::CoverObject data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

LevelObject *CoverObject::NewAndLoad(const Structs::CoverObject &data, bool unknown)
{
    CoverObject *object = New(unknown);
    object->Load(data);
    object->WarmUp();
    return object;
}

CoverObject::CoverObject(bool unknown) : LevelObject(unknown), body(0) {}

void CoverObject::Release()
{
    DestroyBody(PhysicAttributes::s_world, body, true);
    LevelObject::Release();
}

GameObjectType::Enum CoverObject::sType = GameObjectType::COVER_OBJECT;
