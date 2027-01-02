// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Deletes the sound packs of the vehicles. The views of the classes are partial.
// The order of the cold release blocks proves the explicit call of finalize() before the delete: the null test of the
// delete is folded later, but it lowers the estimated frequency of the blocks of the destructor.
#define GAME_INLINE_STRING_RELEASE
#include "../core/LibraryContainers.h"

void operator delete(void *memory);
void operator delete[](void *memory);

namespace Structs {
struct VehicleSoundPack {
    typedef std::vector<String, GameAllocator<String> > Labels;
    typedef std::vector<int, GameAllocator<int> > Values;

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

// Retail has a shared copy of this member (0x405060), because other functions of the original file call it too.
// Without the instance, GCC expands the member in the destructor of the string early, which changes the registers.
template void String::_Rep::_M_dispose(const GameAllocator<char> &);

class SoundManager {
public:
    static void destroyVehicleSoundPacks();

private:
    static Structs::VehicleSoundPack **s_vehicleSoundPacks;
    static int s_numVehicleSoundPacks;
    static NPCVehicleSoundPack **s_npcVehicleSoundPacks;
    static int s_numNpcVehicleSoundPacks;
};

void SoundManager::destroyVehicleSoundPacks()
{
    if (s_vehicleSoundPacks) {
        for (int i = 0; i < s_numVehicleSoundPacks; ++i) {
            Structs::VehicleSoundPack *const pack = s_vehicleSoundPacks[i];
            if (pack) {
                pack->finalize();
                delete pack;
            }
        }
        delete[] s_vehicleSoundPacks;
        s_vehicleSoundPacks = 0;
        s_numVehicleSoundPacks = 0;
    }
    if (s_npcVehicleSoundPacks) {
        for (int i = 0; i < s_numNpcVehicleSoundPacks; ++i) {
            NPCVehicleSoundPack *&pack = s_npcVehicleSoundPacks[i];
            if (pack)
                delete pack;
            pack = 0;
        }
        if (s_npcVehicleSoundPacks)
            delete[] s_npcVehicleSoundPacks;
        s_npcVehicleSoundPacks = 0;
    }
}
