// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace glitch {
namespace core {

template <class T>
struct vector3d {
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};

}
}

class Character {
public:
    // Slot numbers come from retail call sites; unnamed slots are padding.
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void unknown_v070(); virtual void unknown_v074(); virtual void unknown_v078();
    virtual void unknown_v07c(); virtual void unknown_v080(); virtual void unknown_v084();
    virtual void unknown_v088(); virtual void unknown_v08c(); virtual void unknown_v090();
    virtual void unknown_v094(); virtual void unknown_v098(); virtual void unknown_v09c();
    virtual void unknown_v0a0(); virtual void unknown_v0a4(); virtual void unknown_v0a8();
    virtual void unknown_v0ac(); virtual void unknown_v0b0(); virtual void unknown_v0b4();
    virtual void unknown_v0b8(); virtual void unknown_v0bc(); virtual void unknown_v0c0();
    virtual void unknown_v0c4(); virtual void unknown_v0c8(); virtual void unknown_v0cc();
    virtual void unknown_v0d0(); virtual void unknown_v0d4(); virtual void unknown_v0d8();
    virtual void unknown_v0dc(int argument);

    void setHealth(int health);

    unsigned char unknown_004[2236];
    int combatStance; // Name inferred.
};

class SpawnMgr {
public:
    static SpawnMgr *Get();
    void spawnSingleAlliedZombieFor(Character *owner, const glitch::core::vector3d<float> &position, int unknown);
};

// Replaces a character by a zombie allied with the owner.
class TurnCharacterIntoZombie {
public:
    virtual void execute();

private:
    int unknown_04;
    Character *m_character;
    Character *m_owner;
};

void TurnCharacterIntoZombie::execute()
{
    SpawnMgr::Get()->spawnSingleAlliedZombieFor(m_owner, m_character->GetPosition(), m_character->combatStance);
    m_character->setHealth(0);
    m_character->unknown_v0dc(0);
}
