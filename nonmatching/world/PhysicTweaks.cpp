// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: onSetValue: 2 of 106 words, retail copies the vehicle pointer to another register before the first test
// The other functions here match and live in src/game; they are kept so the file compiles.
#include <stddef.h>

void *CustomAlloc(unsigned int size, const char *file, int line, int category);

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace std {
template <class T> struct char_traits;
template <class T> class allocator;
template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string &operator=(const T *text) { return assign(text, __builtin_strlen(text)); }
    basic_string &assign(const T *text, unsigned int length);

    int compare(const T *text) const;

private:
    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

inline bool operator==(const string &left, const char *right)
{
    return left.compare(right) == 0;
}
}

namespace glitch {
class IDevice;
}

namespace glf {

namespace debugger {
class Tweakable {
public:
    Tweakable();
    virtual ~Tweakable();
    virtual const char *GetInstanceName() const = 0;
    virtual void *GetXML() const;
    virtual void WriteValues(std::string &values);
    virtual void OnSetValue(const std::string &name) = 0;
    void SendValues();

protected:
    // A node of the tree that groups the tweaks.
    struct Group {
        unsigned char unknown_00[28];
        Group *parent;
    };

    unsigned char unknown_04[56];
    Group *currentGroup;
    std::string instanceName;
    unsigned char unknown_44[16];
};
}
}

namespace glitch { namespace debugger {
class CTweakable : public glf::debugger::Tweakable {
public:
    CTweakable(void *instance) : instance(instance) {}
    virtual ~CTweakable() {}
    virtual const char *GetInstanceName() const;
    virtual void OnSetValue(const std::string &name);
    virtual const char *getInstanceName() const;
    virtual void onSetValue(const std::string &name);

protected:
    void registerVariable(const char *name, bool &value);
    void registerVariable(const char *name, int &value);
    void registerVariable(const char *name, float &value);
    void pushGroup(const char *name);
    void popGroup() { currentGroup = currentGroup->parent; }

    void *instance;
};
} }

class Node {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setVisible(bool visible);

    unsigned char unknownData_04[244];
    unsigned int flags;
};

class Vehicle {
public:
    unsigned char unknown_00[80];
    int metatype;
    unsigned char unknown_54[72];
    Node *node;
};

class Player {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual Vehicle *getVehicle() const;

    static Player *s_player;
};

struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    int getType(int metatype) const { return metatypes[metatype].type; }

private:
    unsigned char unknown_00[16];
    MetatypeInfo *metatypes;
};

// The name of the container is in no symbol that is used here.
namespace std {
template <class T> class GameVector {
public:
    unsigned int size() const { return last - first; }
    T &operator[](unsigned int index) { return first[index]; }

private:
    T *first;
    T *last;
    T *capacityEnd;
};
}

class GS3DStuff {
public:
    static std::GameVector<Vehicle *> s_vehicles;
};

class Car {
public:
    static void LoadPhysicsTweakParams();
};

class Moto {
public:
    static void LoadPhysicsTweakParams();
};

class PhysicTweaks : public glitch::debugger::CTweakable {
public:
    static PhysicTweaks *Create(glitch::IDevice *device);
    PhysicTweaks(glitch::IDevice *device);
    __attribute__((used)) virtual ~PhysicTweaks() {}
    virtual void onSetValue(const std::string &name);
};

PhysicTweaks *PhysicTweaks::Create(glitch::IDevice *device)
{
    return new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Core/tweak.cpp", 1333, 1) PhysicTweaks(device);
}

void PhysicTweaks::onSetValue(const std::string &name)
{
    if (name == "gDebugCollisionMesh") {
        for (int i = 0; i < GS3DStuff::s_vehicles.size(); ++i) {
            Node *const node = GS3DStuff::s_vehicles[i]->node;
            if (node) {
                if ((node->flags & 24) == 24)
                    node->setVisible(false);
                else
                    node->setVisible(true);
            }
        }
    }
    if (name == "Refresh") {
        const Vehicle *const vehicle = Player::s_player->getVehicle();
        if (vehicle && GameObjectManager::sGom.getType(vehicle->metatype) == 4)
            Car::LoadPhysicsTweakParams();
        SendValues();
    }
    if (name == "RefreshMoto") {
        Vehicle *const vehicle = Player::s_player->getVehicle();
        if (vehicle && (GameObjectManager::sGom.getType(vehicle->metatype) == 5 || vehicle->metatype == 5))
            Moto::LoadPhysicsTweakParams();
        SendValues();
    }
}
