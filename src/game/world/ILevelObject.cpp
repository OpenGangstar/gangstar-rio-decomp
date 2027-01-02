class DataStream;
class LevelObject;

struct GameObjectType {
    enum Enum {
        FIRST
    };
};

struct Rtti {
    const char *m_name; // meaning inferred
    const Rtti *m_parent;
};

class GameObjectManager {
public:
    static void Register(GameObjectType::Enum type, const char *name, LevelObject *(*create)(bool),
                         LevelObject *(*load)(DataStream &, bool));
};

class Player {
public:
    static const Rtti sRtti;
};

class ILevelObject {
public:
    virtual const Rtti *GetRtti() const;

    static void Register(GameObjectType::Enum type, const char *name, LevelObject *(*create)(bool),
                         LevelObject *(*load)(DataStream &, bool));

    template <class T>
    bool is();

    static const Rtti sRtti;
};

const Rtti *ILevelObject::GetRtti() const
{
    return &sRtti;
}

void ILevelObject::Register(GameObjectType::Enum type, const char *name, LevelObject *(*create)(bool),
                            LevelObject *(*load)(DataStream &, bool))
{
    GameObjectManager::Register(type, name, create, load);
}

template <class T>
bool ILevelObject::is()
{
    if (this) {
        for (const Rtti *rtti = GetRtti(); rtti; rtti = rtti->m_parent) {
            if (rtti == &T::sRtti)
                return true;
        }
    }
    return false;
}

// Retail has this instance as a separate function.
template bool ILevelObject::is<Player>();
