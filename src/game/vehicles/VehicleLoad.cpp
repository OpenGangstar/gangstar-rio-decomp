// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=1700
//
// The inlining limits are fitted, and only the matching bytes support them. Retail used up the budget of its large file
// between the release of the animator in Load and the releases of the two nodes found by name, which stay calls. Any
// tested limit from 1650 to 1750 gives the same code; 1760 does not.
//
// Vehicle::Load, apart from Vehicle.cpp because it uses the library containers and the vehicle record.
// The Miami Vindication version was the starting point.

#define VEHICLE_USES_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#define GAME_INLINE_STRING_ASSIGN
#define GAME_VECTOR_GROWTH
#define GAME_VECTOR_FILL
#include "Vehicle.h"

extern "C" double acos(double value);
extern "C" double sqrt(double value);

class WeaponManager {
public:
    static Weapon *createWeapon(int type, bool unknown);
};

// Only the members that Load reads have been checked. The types follow core/StructsRecords.h.
namespace Structs {
struct GameObjectBasic {
    unsigned char unknown_00[24];
    int unknown_18;
    int unknown_1c;
    int unknown_20;
    unsigned char unknown_24[64];
};

struct Vehicle : GameObjectBasic {
    typedef std::vector<int> IntegerList;

    bool unknown_64;
    int unknown_68;
    int unknown_6c;
    float unknown_70;
    bool unknown_74;
    bool unknown_75;
    bool unknown_76;
    int unknown_78;
    int unknown_7c;
    int unknown_80;
    int unknown_84;
    int unknown_88;
    float unknown_8c;
    int unknown_90;
    float unknown_94;
    bool unknown_98;
    IntegerList unknown_9c;
    int unknown_a8;
    int unknown_ac;
    float unknown_b0;
    int unknown_b4;
    float unknown_b8;
    int unknown_bc;
    int unknown_c0;
    float unknown_c4;
    float unknown_c8;
    float unknown_cc;
    int unknown_d0;
    String unknown_d4;
    bool unknown_d8;
    int unknown_dc;
    int unknown_e0;
    bool unknown_e4;
    bool unknown_e5;
    int unknown_e8;
    int unknown_ec;
    bool unknown_f0;
    int unknown_f4;
    int unknown_f8;
    int unknown_fc;
    int unknown_100;
    String unknown_104;
    int unknown_108;
    int unknown_10c;
    int unknown_110;
    bool unknown_114;
    bool unknown_115;
    bool unknown_116;
    int unknown_118;
    int unknown_11c;
    int unknown_120;
    String unknown_124;
    int unknown_128;
    float unknown_12c;
    float unknown_130;
    float unknown_134;
    float unknown_138;
    float unknown_13c;
    float unknown_140;
    float unknown_144;
    float unknown_148;
    float unknown_14c;
    float unknown_150;
    int unknown_154;
    int unknown_158;
    float unknown_15c;
    int unknown_160;
    float unknown_164;
};

struct NPCVehicleSoundPack {
    String unknown_00;
    int vehicle;
    String unknown_08;
};
}

// Retail calls this copy.
namespace std {
template <> size_t vector<int, GameAllocator<int> >::_M_check_len(size_t count, const char *message) const;
}

template class boost::intrusive_ptr<glitch::scene::ISceneNode>;

// The mesh whose morphing weights show the damage of the body.
class VehicleRootNode : public glitch::collada::CSceneNode {
public:
    struct MorphingController {
        unsigned char unknown_00[8];
        CCarMorphingMesh *mesh;
    };

    MorphingController *getMorphing() const { return morphing; }

    unsigned char unknown_128[36];
    MorphingController *morphing;
};

namespace glitch {
namespace core {
// Retail keeps a copy of this one, so GCC expands it only after it has estimated the frequencies.
template <> __attribute__((used)) inline vector3d<float> &vector3d<float>::normalize()
{
    const float length = X * X + Y * Y + Z * Z;
    if (length == 0.0f)
        return *this;
    return *this *= 1.0f / sqrtf(length);
}
}
}

// The body of Vehicle::grabSceneNode is that of VehicleGrabSceneNode.cpp and is not emitted here (gnu_inline). It stands
// before Load in the retail file. As a further user of the release of scene nodes it makes GCC expand
// vector3d::normalize before the last releases in Load, as retail does.
namespace glf {
class Thread {
public:
    static bool sIsMain();
};
}

extern inline __attribute__((gnu_inline, used)) ISceneNode *Vehicle::grabSceneNode(int type, void ***cache, bool unknown)
{
    ISceneNode *const result = LevelObject::grabSceneNode(type ? type : 24, cache, unknown);
    getLodNodes();
    if (crushedNode)
        crushedNode->setVisible(false);
    VehicleNodeCache *const nodes = reinterpret_cast<VehicleNodeCache *>(*cache);
    unknown_0dc = nodes->bodyNode;
    morphingMesh = nodes->morphingMesh;
    for (int i = 0; i < doorCount; ++i) {
        doors[i].dummy = nodes->doorDummies[i];
        if (nodes->doorAnimators[i]) {
            doors[i].node = nodes->doorAnimators[i];
            doors[i].openAnimation = doors[i].node->getAnimationIndex("car_open_door");
            doors[i].closeAnimation = doors[i].node->getAnimationIndex("car_close_door");
        }
    }
    for (int i = 0; i < seatCount; ++i)
        seats[i].dummy = nodes->seatDummies[i];
    if (nodes->turretParent && turretWeapon) {
        nodes->turretParent->addChild(turretWeapon->sceneNode.get());
        turretWeapon->sceneNode.get()->setVisible(true);
        turretBarrel = turretWeapon->sceneNode.get()->getSceneNodeFromUID("gun_barrel-node").get();
    }
    unknown_560 = nodes->unknown_34;
    unknown_564 = nodes->unknown_38;
    unknown_568 = nodes->unknown_3c;
    secondaryNode = nodes->secondaryNode;
    ISceneNode *const shadow = sceneNode->getSceneNodeFromUID("shadow-node").get();
    if (shadow)
        shadow->getParent()->slot_0d4(1);
    if (glf::Thread::sIsMain())
        Vehicle::PostLoad(false);
    unknown_6c8 = true;
    if (nodes->effectsParent)
        effectsParent = nodes->effectsParent;
    frontLights.lights[0].dummyName = gCarLightBdae[0].firstDummy;
    frontLights.lights[1].dummyName = gCarLightBdae[0].secondDummy;
    frontLights.pool = SceneNodeManager::getInstance()->findOrCreatePool(gCarLightBdae[0].file, 0, 0);
    frontLights.SetScene(sceneNode.get());
    rearLights.lights[0].dummyName = gCarLightBdae[1].firstDummy;
    rearLights.lights[1].dummyName = gCarLightBdae[1].secondDummy;
    rearLights.pool = SceneNodeManager::getInstance()->findOrCreatePool(gCarLightBdae[1].file, 0, 0);
    rearLights.SetScene(sceneNode.get());
    sirenLights.lights[0].dummyName = gCarLightBdae[2].firstDummy;
    sirenLights.lights[1].dummyName = gCarLightBdae[2].secondDummy;
    sirenLights.pool = SceneNodeManager::getInstance()->findOrCreatePool(gCarLightBdae[2].file, 0, 0);
    sirenLights.SetScene(sceneNode.get());
    return result;
}

// The insertion of several values uses the difference of iterators as well. With this second user GCC expands the
// difference late, and the growth in Load keeps the insertion point in a register of its own.
template void std::vector<int>::_M_fill_insert(iterator position, size_t count, const int &value);

void Vehicle::Load(const Structs::Vehicle &data)
{
    const_cast<Structs::Vehicle &>(data).unknown_18 |= 0x400;
    LevelObject::Load(data, 0);
    setTypeFlag(2);
    getLodNodes();
    switch (metaType) {
    case 160:
    case 491:
    case 492:
    case 525:
        unknown_460 = false;
        break;
    }
    burnoutEnabled = data.unknown_74;
    wheelieEnabled = data.unknown_76;
    wheelieScale = data.unknown_164;
    turretWeapon = WeaponManager::createWeapon(data.unknown_10c, false);
    unknown_368 = data.unknown_e5;
    unknown_369 = data.unknown_e4;
    crushOffset = data.unknown_8c;
    unknown_1a8 = data.unknown_64;
    unknown_1aa = data.unknown_75;
    overrideCharacterTurn = data.unknown_116;
    overrideCharacterLean = data.unknown_115;
    initDoorsAndSeats(data.unknown_11c);
    uniqueId = data.unknown_7c;
    unknown_3a8 = data.unknown_154;
    unknown_5f0 = data.unknown_20 * data.unknown_20;
    gearProfile = data.unknown_d0;
    accelerationForce = data.unknown_ac;
    reverseForce = data.unknown_118;
    braking = data.unknown_6c * data.unknown_70;
    mass = data.unknown_f4;
    weight = mass * static_cast<double>(9.80665f);
    unknown_308 = data.unknown_c4;
    unknown_30c = data.unknown_c8;
    unknown_310 = data.unknown_cc;
    unknown_314 = data.unknown_80;
    unknown_300 = data.unknown_158;
    tireGrip = data.unknown_148;
    unknown_2f8 = data.unknown_14c;
    unknown_2fc = data.unknown_94;
    baseMaxSpeed = maxSpeed = data.unknown_100 * 1000.0f / 3600.0f;
    defaultRadioStation = data.unknown_90;
    unknown_470 = data.unknown_13c;
    unknown_474 = data.unknown_130;
    unknown_478 = data.unknown_134;
    unknown_47c = data.unknown_138;
    unknown_480 = data.unknown_15c;
    trailWidth = data.unknown_160;
    unknown_320 = data.unknown_c0;
    unknown_318 = data.unknown_88;
    unknown_494 = data.unknown_140;
    unknown_498 = data.unknown_144;
    unknown_4f5 = data.unknown_f0;
    unknown_0e4 = data.unknown_68;
    damageFactor = data.unknown_150;
    health = baseMaxHealth = maxHealth = data.unknown_fc;
    achievementId = data.unknown_78;
    unknown_698 = data.unknown_108;
    unknown_69c = data.unknown_f8;
    unknown_6a0 = data.unknown_a8;
    unknown_6a4 = data.unknown_ec;
    unknown_6a8 = data.unknown_e8;
    const float height = unknown_6a0;
    const float radius = unknown_69c;
    const float distance = sqrt(static_cast<double>(radius) * radius - static_cast<double>(height) * height);
    vector3df direction(0.0f, distance, height);
    direction.normalize();
    unknown_548 = 0;
    unknown_6ac = acos(clamp(direction.dotProduct(vector3df(0.0f, 1.0f, 0.0f)), -1.0f, 1.0f));
    unknown_0ec = data.unknown_b0;
    unknown_0f0 = data.unknown_b8;
    impactDamageScale = data.unknown_84;
    if (!hasNodePool()) {
        GS3DStuff::SetColor(sceneNode.get(), glitch::video::SColor(102, 102, 102, 255), GS3DStuff::COLOR_3);
        GS3DStuff::SetColor(sceneNode.get(), glitch::video::SColor(229, 229, 229, 255), GS3DStuff::COLOR_2);
        boost::intrusive_ptr<ISceneNodeAnimator> animator;
        vector3df angles;
        GetRotation().toEulerDegree(angles);
        rotationX = angles.X;
        rotationY = angles.Y;
        rotationZ = angles.Z;
        morphingMesh = static_cast<const VehicleRootNode *>(sceneNode.get())->getMorphing()->mesh;
        for (int i = 0; i < doorCount; ++i) {
            doors[i].dummy = sceneNode.get()->getSceneNodeFromUID(
                DoorsAndSeats::getInstance()->getDoorDummy(doorsAndSeatsIndex, i)).get();
            if (*DoorsAndSeats::getInstance()->getAnimationFile(doorsAndSeatsIndex, i)) {
                animator = glitch::collada::CColladaDatabase::constructAnimator(
                    DoorsAndSeats::getInstance()->getAnimationFile(doorsAndSeatsIndex, i), 0);
                doors[i].node = animator.get();
                doors[i].node->getTimelineController()->setLoop(false);
                doors[i].node->getTimelineController()->setCurrentTime(doors[i].node->getTimelineController()->endTime);
                sceneNode->addAnimator(doors[i].node);
            }
        }
        for (int i = 0; i < seatCount; ++i)
            seats[i].dummy = sceneNode.get()->getSceneNodeFromUID(
                DoorsAndSeats::getInstance()->getSeatDummy(doorsAndSeatsIndex, i)).get();
        unknown_568 = sceneNode.get()->getSceneNodeFromUID("car_body-mesh-morpher-skin").get();
        secondaryNode = sceneNode->getSceneNodeFromUID("shadow-node").get();
        if (secondaryNode)
            secondaryNode->getParent()->slot_0d4(1);
        loadExtraNodeElements();
        if (objectFlags8 & 1)
            CreateBody();
        enableSkinning(false);
        enableBackfaceCulling(true);
    }
    explosionType = data.unknown_bc;
    slot_184();
    smallImpactSound = data.unknown_124;
    mediumImpactSound = data.unknown_104;
    hardImpactSound = data.unknown_d4;
    highlightOffset = data.unknown_e0;
    unknown_6e8 = data.unknown_12c;
    soundPack = SoundManager::getVehicleSoundPack(data.unknown_128);
    Structs::NPCVehicleSoundPack *npcSoundPack = SoundManager::getNPCVehicleSoundPack(data.unknown_110);
    if (npcSoundPack) {
        npcEngineSound = npcSoundPack->unknown_00;
        npcSecondEngineSound = npcSoundPack->unknown_08;
    }
    npcMaxSpeed = data.unknown_100;
    baseNpcMaxSpeed = data.unknown_100;
    for (int i = 0; static_cast<unsigned int>(i) < data.unknown_9c.size(); ++i)
        unknown_284.push_back(data.unknown_9c[i]);
    const_cast<Structs::Vehicle &>(data).unknown_9c.clear();
    setAttacked(false);
    unknown_700 = data.unknown_d8;
    unknown_704 = data.unknown_dc;
    unknown_708 = data.unknown_120;
    unknown_7f4 = data.unknown_b4;
    unknown_70c = data.unknown_98;
}
