// FLAGS: -O3 -fno-strict-aliasing
// Reused from gangstar-mv-decomp src/game/world/GameObjectList.cpp, adapted to Rio:
// the list keeps a frame action, objects use other offsets and slots, and Print logs.

namespace glf {

class Console {
public:
    static void Println(const char *format, ...);
};

}



class LevelObject;

// Observed callback slot 0. Apply is the WCH descriptive name.
class ForEachFunction {
public:
    virtual void Apply(LevelObject &object, int context) = 0;
};

// Observed condition slot 0.
class IterationCondition {
public:
    virtual bool IsRespected(LevelObject &object, int context) const = 0;
};

// Retail vtable _ZTV22IterationConditionName: one slot, IsRespected.
class IterationConditionName : public IterationCondition {
public:
    IterationConditionName(const char *name) : name(name) {}
    bool IsRespected(LevelObject &object, int context) const;

private:
    const char *name; // +4
};

struct LevelObjectType {
    unsigned char unknown_00[16];
    int category;
};

namespace glitch {
namespace core {
template <typename T> class aabbox3d;
class quaternion;
template <typename T> class vector3d;
}

namespace scene {
class ISceneNode;
}
}

class Character;
class Rtti;
class b2Body;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::quaternion &);
    virtual void moveTo(LevelObject *);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character *);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);

    void SetName(const char *name);
    void Print();

    unsigned char unknown_04[12];
    LevelObject *previous;
    LevelObject *next;
    unsigned char unknown_18[24];
    const char *name; // offset only confirmed by ScriptManager::findObject
    class GameObjectList *objectList;
    unsigned char unknown_38[20];
    LevelObjectType *type;
    int metatype;
};

class GameObjectManager {
public:
    void RemoveAndDestroy(LevelObject *object);
    LevelObject *CreateGameObjectFromMetatype(int metatype);
    void Add(LevelObject *object, int list);

    static GameObjectManager sGom;

    unsigned char unknown_00[4]; // the full size is unknown
};


class GameObjectList {
public:
    GameObjectList();
    virtual ~GameObjectList();
    virtual void Add(LevelObject *object, bool flag);
    virtual LevelObject *Remove(LevelObject *object);
    virtual LevelObject *RemoveAndDestroy(LevelObject *object);
    int Size() const;
    void InsertAfter(LevelObject *object, LevelObject *previous);
    LevelObject *GetFirst() const { return first; }
    void Clear();
    void SetObjectFrameAction(int action);
    int GetObjectFrameAction();
    void Print() const;
    void UpdateGameObjects(int elapsed, bool skip);
    void ForEach(ForEachFunction &function, bool flag) const;
    LevelObject *GetNext(const IterationCondition &condition, const LevelObject *object,
                         bool flag, int *context = 0) const;
    LevelObject *GetFirst(const IterationCondition &condition, bool flag, int *context = 0) const;
    LevelObject *GetGameObjectByName(const char *name, bool flag, bool replace) const;
    void ForEachIf(ForEachFunction &function, const IterationCondition &condition, bool flag) const;
    bool FillList(const IterationCondition &condition, int capacity, LevelObject** objects,
                  int &count, bool flag) const;

private:
    int objectFrameAction;
    LevelObject *first;
    LevelObject *last;
};

GameObjectList::GameObjectList()
{
    objectFrameAction = -1;
    first = 0;
    last = 0;
}

void GameObjectList::SetObjectFrameAction(int action)
{
    objectFrameAction = action;
}

int GameObjectList::GetObjectFrameAction()
{
    return objectFrameAction;
}

void GameObjectList::Print() const
{
    for (LevelObject *object = first; object; object = object->next) {
        glf::Console::Println("\t");
        object->Print();
    }
}

int GameObjectList::Size() const
{
    int count = 0;
    for (LevelObject *object = first; object; object = object->next)
        ++count;
    return count;
}

void GameObjectList::InsertAfter(LevelObject *object, LevelObject *previous)
{
    LevelObject *next = previous->next;
    if (next) {
        next->previous = object;
        object->next = next;
    }
    previous->next = object;
    object->previous = previous;
    if (last == previous)
        last = object;
    object->objectList = this;
}

LevelObject *GameObjectList::Remove(LevelObject *object)
{
    LevelObject *next = object->next;
    if (object->previous)
        object->previous->next = object->next;
    if (first == object)
        first = object->next;
    if (object->next)
        object->next->previous = object->previous;
    if (last == object)
        last = object->previous;
    object->previous = 0;
    object->next = 0;
    object->objectList = 0;
    return next;
}

void GameObjectList::Add(LevelObject *object, bool)
{
    if (first)
        InsertAfter(object, last);
    else {
        first = object;
        last = object;
        object->objectList = this;
    }
}

LevelObject *GameObjectList::RemoveAndDestroy(LevelObject *object)
{
    LevelObject *next = Remove(object);
    object->Release();
    return next;
}


void GameObjectList::Clear()
{
    LevelObject *object = GetFirst();
    while (object) {
        LevelObject *next = object->next;
        object->Release();
        object = next;
    }
    first = 0;
    last = 0;
}

GameObjectList::~GameObjectList()
{
    Clear();
}

void GameObjectList::UpdateGameObjects(int elapsed, bool skip)
{
    LevelObject *object = GetFirst();
    while (object) {
        LevelObject *next = object->next;
        if (!skip)
            object->Update(elapsed);
        object = next;
    }
}

void GameObjectList::ForEach(ForEachFunction &function, bool) const
{
    for (LevelObject *object = GetFirst(); object; object = object->next)
        function.Apply(*object, 0);
}

LevelObject *GameObjectList::GetNext(const IterationCondition &condition,
                                     const LevelObject *object, bool, int *context) const
{
    LevelObject *next = object->next;
    while (next) {
        if (condition.IsRespected(*next, context ? *context : 0))
            break;
        next = next->next;
    }
    return next;
}

LevelObject *GameObjectList::GetFirst(const IterationCondition &condition, bool flag,
                                      int *context) const
{
    if (!first)
        return 0;
    if (condition.IsRespected(*first, context ? *context : 0))
        return first;
    return GetNext(condition, first, flag, context);
}

bool GameObjectList::FillList(const IterationCondition &condition, int capacity,
                              LevelObject** objects, int &count, bool flag) const
{
    count = 0;
    // Miami passes the same context word to both iterator calls without a prior store.
    int context;
    for (LevelObject *object = GetFirst(condition, flag, &context); object;
         object = GetNext(condition, object, flag, &context)) {
        if (count == capacity)
            return false;
        if (objects)
            objects[count] = object;
        ++count;
    }
    return true;
}

void GameObjectList::ForEachIf(ForEachFunction &function, const IterationCondition &condition,
                               bool flag) const
{
    int context = 0;
    for (LevelObject *object = GetFirst(condition, flag); object;
         object = GetNext(condition, object, flag, &context))
        function.Apply(*object, context);
}

// Finds an object by name. On request, a placeholder (type 3) that asks to be
// replaced is swapped for a freshly created object of its metatype.
LevelObject *GameObjectList::GetGameObjectByName(const char *name, bool flag, bool replace) const
{
    LevelObject *object = GetFirst(IterationConditionName(name), flag, 0);
    if (replace && object && object->type->category == 4
        && object->isDead()) {
        int metatype = object->metatype;
        GameObjectManager::sGom.RemoveAndDestroy(object);
        object = GameObjectManager::sGom.CreateGameObjectFromMetatype(metatype);
        object->SetName(name);
        GameObjectManager::sGom.Add(object, 0);
    }
    return object;
}
