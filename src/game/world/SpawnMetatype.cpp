// FLAGS: -fno-strict-aliasing
class LevelObject {
public:
    int unknown_00;
    int unknown_04;
    unsigned int m_flags;
};

struct ObjectDefinition {
    unsigned char unknown_00[32];
    bool unknown_20;
    unsigned char unknown_21[23];
};

class GameObjectManager {
public:
    void disable(LevelObject *object, bool unknown);

    static GameObjectManager sGom;

    unsigned char unknown_00[16];
    ObjectDefinition *m_definitions;
};

// Layout of the std::vector that the retail class holds.
struct ObjectVector {
    unsigned int size() const { return m_end - m_begin; }
    LevelObject *back() const { return *(m_end - 1); }
    void pop_back() { --m_end; }

    LevelObject **m_begin;
    LevelObject **m_end;
    LevelObject **m_capacity;
};

class SpawnMetatype {
public:
    void Drop();

private:
    int m_type;
    unsigned int m_minimumCount; // name inferred
    ObjectVector m_objects;
    unsigned char unknown_14[24];
    int m_references;
    int unknown_30;
    int unknown_34;
};

void SpawnMetatype::Drop()
{
    if (!GameObjectManager::sGom.m_definitions[m_type].unknown_20)
        return;
    if (m_references > 0 && --m_references == 0) {
        while (m_objects.size() > m_minimumCount) {
            LevelObject *object = m_objects.back();
            m_objects.pop_back();
            GameObjectManager::sGom.disable(object, false);
            object->m_flags |= 0x800;
        }
        unknown_34 = 0;
    }
}
