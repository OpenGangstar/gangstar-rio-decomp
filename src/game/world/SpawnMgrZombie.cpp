// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#include "SpawnMgr.h"

extern "C" long lrand48();

// The weapon of a character. Partial layout; the names of the members and of the function are inferred from their use.
struct Weapon {
    // Sets the current value to the maximum.
    void fill()
    {
        if (maximum > 0)
            current = static_cast<float>(maximum) * 2.0f - static_cast<float>(maximum);
    }

    unsigned char unknown_00[228];
    int maximum;
    int current;
};

// Partial layout.
// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class Character : public LevelObject {
public:
    virtual void Load(const Structs::GameObjectBasic &, glitch::collada::CColladaFactory *);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *);
    virtual Vehicle *getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual void takeCover(bool);
    virtual void leaveCover(bool);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual Weapon *getWeapon() const;

    void setFollowTarget(LevelObject *target);
    void triggerVoodooParticles();
    void setAllied(LevelObject *owner)
    {
        setFollowTarget(owner);
        followMode = 3;
        lifeTime = 40000;
        triggerVoodooParticles();
    }

private:
    unsigned char unknown_6c[2256 - 108];
    int followMode;
    unsigned char unknown_8d4[2824 - 2260];
    int lifeTime; // Milliseconds; name inferred.
};

static const int sZombies[] = {526, 527, 528, 529, 530};

// Creates a zombie that follows a character. The kind selects a part of the
// list of zombies; any other value allows all of them. The names of the two
// parts are guesses.
void SpawnMgr::spawnSingleAlliedZombieFor(Character *owner, const Vector3 &position, int kind)
{
    static const int *sFast = sZombies;
    static int sFastCount = 2; // Not constant: retail sets the next pointer at run time.
    static const int *sSlow = sZombies + sFastCount;
    int metatype;
    if (kind == 0)
        metatype = sSlow[static_cast<unsigned int>(lrand48()) % 3];
    else if (kind == 1)
        metatype = sFast[static_cast<unsigned int>(lrand48()) % 2];
    else
        metatype = sZombies[static_cast<unsigned int>(lrand48()) % 5];
    LevelObject *const object = GameObjectManager::sGom.SpawnGameObject(metatype);
    if (object) {
        SpawnPoint::view(object)->flags |= 0x100;
        object->setSpawnType(SpawnPoint::view(object)->metatypeInfo->type);
        object->OnSpawn();
        const glitch::core::quaternion rotation = owner->GetRotation();
        object->SetRotation(rotation);
        object->SetPosition(position);
        PhysicAttributes *const physics = SpawnPoint::view(object)->physics;
        if (physics) {
            const Vector3 center = object->GetPosition();
            const glitch::core::aabbox3d<float> &box = object->getBoundingBox();
            physics->Init(center, box.MaxEdge.Z - box.MinEdge.Z);
        }
        clearName(SpawnPoint::view(object)->name);
        Character *const zombie = static_cast<Character *>(object);
        zombie->setAllied(owner);
        zombie->playSFX(85);
        zombie->getWeapon()->fill();
    }
}
