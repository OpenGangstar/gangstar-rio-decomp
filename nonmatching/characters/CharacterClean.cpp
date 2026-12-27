// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
//
// Character::clean: returns a character to its initial state before it goes
// back to the pool.
//
// Difference: size 2208, retail 2212. Sections (retail offsets):
//   +0x000..+0x144  weapon, sound, vehicle, flags      exact
//   +0x144..+0x1b0  search in the intersection queue   r3 here for r2 in retail;
//                   the removal is out of line here and inline in retail
//   +0x1b0..+0x4e0  animations, cover, weapon infos    exact
//   +0x4e0..+0x620  loop over the materials            the release of the last
//                   reference is inline here and out of line in retail
//   +0x620..+0x8a4  out-of-line blocks                 same code, other order
// Retail inlined the accessors of this function after it had estimated the
// block frequencies, which the last option reproduces, but it inlined the
// comparison of the list iterators before.
// Tried: five forms of the search, two of the comparison, five of the release.
#define STRING_DESTRUCTOR_OUT_OF_LINE
#include "../../src/game/characters/CharacterInternal.h"

extern bool gDebugIntersectionQueue;

namespace std {
// Linked list of the retail GCC C++ library; only the members used here.
struct _List_node_base {
    void hook(_List_node_base *position);
    void unhook();

    _List_node_base *next;
    _List_node_base *previous;
};
}

// Names inferred: the drivers that wait at one intersection.
struct IntersectionQueue : public std::_List_node_base {
    struct Node : public std::_List_node_base {
        Character *driver;
    };

    void erase(std::_List_node_base *node)
    {
        node->unhook();
        operator delete(node);
    }

    unsigned char unknown_08[16];
};

struct DriverIterator {
    explicit DriverIterator(std::_List_node_base *node) : node(node) {}
    Character *&operator*() const { return static_cast<IntersectionQueue::Node *>(node)->driver; }
    DriverIterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator==(const DriverIterator &other) const { return node == other.node; }
    bool operator!=(const DriverIterator &other) const { return node != other.node; }

    std::_List_node_base *node;
};

inline DriverIterator findDriver(DriverIterator first, DriverIterator last, Character *const &driver)
{
    while (first != last && !(*first == driver))
        ++first;
    return first;
}

// Names inferred.
struct EnvZone {
    struct Lighting {
        unsigned char unknown_00[8];
        bool unknown_08;
    };

    unsigned char unknown_00[228];
    const Lighting *lighting;
};

class EnvZoneMgr {
public:
    static EnvZoneMgr *Get();

    int unknown_00;
    const EnvZone *zone;
};

inline WeaponManager *WeaponManager::getInstance()
{
    static WeaponManager s_weaponManager;
    return &s_weaponManager;
}

namespace glitch {
namespace collada {

// Names of the members inferred.
class CResFile : public IReferenceCounted {
public:
    struct Library {
        unsigned char unknown_00[100];
        int materialCount;
    };

    struct Document {
        unsigned char unknown_00[32];
        Library *library;
    };

    unsigned char unknown_08[8];
    Document *document;
};

// The collada root node; its name is uncertain.
class CRootSceneNode : public scene::ISceneNode {
public:
    int getLibraryMaterialCount() const { return resource->document->library->materialCount; }

    unsigned char unknown_100[36];
    boost::intrusive_ptr<CResFile> resource;
};

}
}

void Character::clean()
{
    if (getWeapon() && !GameObjectManager::sGom.unknown_f0)
        getWeapon()->cleanShootSound();
    SoundManager::getInstance()->stop(emitter, 0.0f);
    if (vehicle) {
        vehicle->removeOccupant(this);
        stateFlags &= ~STATE_IN_VEHICLE;
    }
    getAIController()->reset();
    setAnimation(79, 1.0f, 125, 0, true);
    resetMass();
    unknown_77d = false;
    isFallenDown = false;
    unknown_77e = false;
    resetAnimationToMonitor();
    stopAllParticles(true);

    const bool keep4 = (objectFlags & 4) != 0;
    const bool keep256 = (objectFlags & 0x100) != 0;
    objectFlags = 0;
    if (keep4)
        objectFlags |= 4;
    else
        objectFlags &= ~4u;
    if (keep256)
        objectFlags |= 0x100;
    else
        objectFlags &= ~0x100u;

    turnDirection = Vector3(0.0f, 0.0f, 0.0f);
    isTurning = false;
    if (physicAttributes && physicAttributes->intersectionQueue) {
        IntersectionQueue &queue = *static_cast<IntersectionQueue *>(physicAttributes->intersectionQueue);
        DriverIterator found = findDriver(DriverIterator(queue.next), DriverIterator(&queue), this);
        if (found != DriverIterator(&queue)) {
            if (gDebugIntersectionQueue)
                glf::Console::Println("%s is cleared (despawned) of the wait queue for intersection %i\n", (*found)->getIdString().c_str(), physicAttributes->intersection);
            queue.erase(found.node);
        }
    }
    cleanPhysic();
    setVehicle(0);
    target = 0;
    vehiclePitch = 0.0f;
    aiSetDestination(0);
    target = 0;
    clearFollowPath();
    if (taggedVehicle) {
        taggedVehicle->taggedBy = 0;
        taggedVehicle = 0;
    }
    if (prop)
        detachProp();
    lastVehicle = 0;
    unknown_6ea = false;
    unknown_6eb = false;
    vehicleFlags = 0;
    mainAnimation.reset();
    subAnimation.reset();
    if (!GameObjectManager::isCritter(this))
        AnimationManager::getInstance()->resetCombatAnimList(*this);
    setAnimation(79, 1.0f, 125, onAnimationEnd, false);
    setAnimation(89, 1.0f, 125, onAnimationEnd, false);
    unknown_6b0 = false;
    assignedVehicleDoor = -1;
    meleeRange = 0;
    enterVehicleInstantly = false;
    setAttacked(0, false);
    if (unknown_554 && coverFixture && !coverFixture->isSensor)
        coverFixture->body->cover->user = 0;
    unknown_554 = false;
    unknown_557 = true;
    coverMovingLeft = false;
    unknown_559 = false;
    coverCameraState = 4;
    coverEdge = -1;
    unknown_564 = 0.0f;
    coverFixture = 0;
    unknown_5b0 = false;
    setCoverState(false);
    unknown_600 = -1;
    unknown_621 = true;
    unknown_622 = true;
    setPreviousWeapon(-1);
    unknown_a07 = false;
    unknown_a08 = false;
    stateFlags = 0;
    if (weaponInfos)
        WeaponManager::getInstance()->releaseWeaponInfos(weaponInfos);
    weaponInfos = 0;
    collidingVehicle = 0;
    unknown_88c = 0;
    removeFromDebugger();

    glitch::collada::CRootSceneNode *node = static_cast<glitch::collada::CRootSceneNode *>(sceneNode.get());
    if (!node)
        return;
    for (int i = 0; i < node->getLibraryMaterialCount(); ++i) {
        glitch::video::MaterialPointer material = node->getMaterial(i);
        if (material.get()) {
            const unsigned short alpha = material->renderer->getParameterID("Object_Alpha", 0);
            if (alpha != 0xffff)
                material->setParameter(alpha, 0, 1.0f);
            const unsigned char technique = material->renderer->getTechniqueID("L1_----_Al_----_----_----_Dm");
            if (technique != 0xff && material->technique == technique) {
                material->technique = material->renderer->getTechniqueID("L1_----_----_----_----_----_----");
                updateShaderTechnique(EnvZoneMgr::Get()->zone->lighting->unknown_08);
            }
        }
    }
}
