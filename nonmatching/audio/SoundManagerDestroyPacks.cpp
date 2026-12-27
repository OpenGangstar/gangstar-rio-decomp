// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: SoundManager::destroyVehicleSoundPacks, 1492 bytes, retail 1496. All statements are in place. Two stack
// slots at +0x30 and +0x48 are swapped, which moves the callee-saved registers and merges two loads at +0x2c0, and
// retail puts the string release blocks of the second loop last. Class views are partial.
// Tried: other forms of the outer loops and of the deletes, single optimization flags (-O2 gives 1496 bytes, but another
// operand order in a comparison), and allocators without declared constructors or destructor.
#define GAME_INLINE_STRING_RELEASE
#include "../../src/game/core/LibraryContainers.h"

void operator delete(void *memory);
void operator delete[](void *memory);


namespace Structs {
struct VehicleSoundPack {
    typedef std::vector<String, GameAllocator<String> > Labels;
    typedef std::vector<int, GameAllocator<int> > Values;

    ~VehicleSoundPack() { finalize(); }
    void finalize()
    {
        labels6c.clear();
        values78.clear();
        values84.clear();
        values90.clear();
        labels38.clear();
        values44.clear();
        values50.clear();
        values5c.clear();
        valuesd0.clear();
        labelsdc.clear();
    }

    int unknown_00;
    String unknown_04;
    unsigned char unknown_08[48];
    Labels labels38;
    Values values44;
    Values values50;
    Values values5c;
    int unknown_68;
    Labels labels6c;
    Values values78;
    Values values84;
    Values values90;
    int unknown_9c;
    int vehicle;
    unsigned char unknown_a4[24];
    String unknown_bc;
    int unknown_c0;
    String unknown_c4;
    unsigned char unknown_c8[8];
    Values valuesd0;
    Labels labelsdc;
    unsigned char unknown_e8[4];
    String unknown_ec;
    unsigned char unknown_f0[16];
    String unknown_100;
    unsigned char unknown_104[20];
};
}

// The sounds of a vehicle in the traffic.
struct NPCVehicleSoundPack {
    String unknown_00;
    int vehicle;
    String unknown_08;
};

class SoundManager {
public:
    static void destroyVehicleSoundPacks();

private:
    static Structs::VehicleSoundPack **s_vehicleSoundPacks;
    static int s_numVehicleSoundPacks;
    static NPCVehicleSoundPack **s_npcVehicleSoundPacks;
    static int s_numNpcVehicleSoundPacks;
};

template <class T> inline void safeDelete(T *&object)
{
    if (object) {
        delete object;
    }
    object = 0;
}

template <class T> inline void safeDeleteArray(T *&array)
{
    if (array)
        delete[] array;
    array = 0;
}

void SoundManager::destroyVehicleSoundPacks()
{
    if (s_vehicleSoundPacks) {
        for (int i = 0; i < s_numVehicleSoundPacks; ++i)
            delete s_vehicleSoundPacks[i];
        delete[] s_vehicleSoundPacks;
        s_vehicleSoundPacks = 0;
        s_numVehicleSoundPacks = 0;
    }
    if (s_npcVehicleSoundPacks) {
        for (int i = 0; i < s_numNpcVehicleSoundPacks; ++i) {
            NPCVehicleSoundPack *&pack = s_npcVehicleSoundPacks[i];
            delete pack;
            pack = 0;
        }
        safeDeleteArray(s_npcVehicleSoundPacks);
    }
}
