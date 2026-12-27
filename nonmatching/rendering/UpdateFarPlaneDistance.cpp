// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// 580 bytes, retail 560: retail places the height clamp inline and evaluates the
// 5000 comparison after merging the paths; the blend arithmetic already agrees.
// In retail the paths without a player and above 20000 keep a known result of that comparison, but GCC threads only
// the second one. Tried without success: the clamp as min by value and by reference, as conditional expression and
// after the merge; a flag for the comparison; the targets and the blend computed first; the height and the vehicle
// test as inline functions.

extern "C" float sqrtf(float value);

namespace glitch {
namespace core {

template <class T>
struct vector3d {
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};

}
}

struct PhonePerformance {
    unsigned char unknown_00[92];
    int m_hiResFarDistance;
    int m_loResFarDistance;
};

struct ObjectTypeInfo {
    unsigned char unknown_00[16];
    int m_category;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;
    static bool isAirplane(int type);

    const ObjectTypeInfo &getTypeInfo(int type) const { return m_typeInfos[type]; }

private:
    unsigned char unknown_00[16];
    ObjectTypeInfo *m_typeInfos;
};

class Vehicle {
public:
    unsigned char unknown_00[80];
    int m_type;
};

class Player {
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
    virtual glitch::core::vector3d<float> getPosition();
    virtual void unknown_v070(); virtual void unknown_v074(); virtual void unknown_v078();
    virtual void unknown_v07c(); virtual void unknown_v080(); virtual void unknown_v084();
    virtual void unknown_v088(); virtual void unknown_v08c(); virtual void unknown_v090();
    virtual void unknown_v094(); virtual void unknown_v098(); virtual void unknown_v09c();
    virtual void unknown_v0a0(); virtual void unknown_v0a4(); virtual void unknown_v0a8();
    virtual void unknown_v0ac(); virtual void unknown_v0b0(); virtual void unknown_v0b4();
    virtual void unknown_v0b8(); virtual void unknown_v0bc(); virtual void unknown_v0c0();
    virtual void unknown_v0c4(); virtual void unknown_v0c8(); virtual void unknown_v0cc();
    virtual void unknown_v0d0(); virtual void unknown_v0d4(); virtual void unknown_v0d8();
    virtual void unknown_v0dc(); virtual void unknown_v0e0(); virtual void unknown_v0e4();
    virtual void unknown_v0e8(); virtual void unknown_v0ec(); virtual void unknown_v0f0();
    virtual void unknown_v0f4(); virtual void unknown_v0f8(); virtual void unknown_v0fc();
    virtual void unknown_v100(); virtual void unknown_v104(); virtual void unknown_v108();
    virtual void unknown_v10c(); virtual void unknown_v110(); virtual void unknown_v114();
    virtual void unknown_v118(); virtual void unknown_v11c(); virtual void unknown_v120();
    virtual void unknown_v124(); virtual void unknown_v128(); virtual void unknown_v12c();
    virtual void unknown_v130(); virtual void unknown_v134(); virtual void unknown_v138();
    virtual void unknown_v13c();
    virtual Vehicle *getVehicle();

    static Player *s_player;
};

extern PhonePerformance *gPhonePerf;
extern float gHiResFarDistance;
extern float gLoResFarDistance;
extern float gZBufferOffsetFactor;

// Flying above 5000 units blends the far planes towards 0.4 times the high
// resolution and 1.8 times the low resolution distance, reached at 20000.
void UpdateFarPlaneDistance()
{
    int hiRes = gPhonePerf->m_hiResFarDistance;
    int loRes = gPhonePerf->m_loResFarDistance;
    float height = 0.0f;
    if (Player::s_player) {
        Vehicle *vehicle = Player::s_player->getVehicle();
        if (vehicle
            && (GameObjectManager::isAirplane(vehicle->m_type)
                || GameObjectManager::sGom.getTypeInfo(vehicle->m_type).m_category == 7)) {
            height = Player::s_player->getPosition().Z;
            if (height > 20000.0f)
                height = 20000.0f;
        }
    }
    gHiResFarDistance = gPhonePerf->m_hiResFarDistance;
    gLoResFarDistance = gPhonePerf->m_loResFarDistance;
    if (height >= 5000.0f) {
        float blend = (height - 5000.0f) / 15000.0f;
        float hiResTarget = hiRes * 0.4f;
        float loResTarget = loRes * 1.8f;
        gLoResFarDistance = sqrtf(blend) * (loResTarget - gLoResFarDistance) + gLoResFarDistance;
        gHiResFarDistance = (gHiResFarDistance - hiResTarget) * (1.0f - blend * blend) + hiResTarget;
        gZBufferOffsetFactor = blend * 12.0f + 3.0f;
    }
}
