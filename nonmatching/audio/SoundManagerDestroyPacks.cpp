// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// NONMATCHING: SoundManager::destroyVehicleSoundPacks has the right size, but 2 of 374 words differ: the operands of
// "rep != empty rep" are swapped in the first string release of the first loop (+0x7c) and in the second one of the
// second loop (+0x38c). GCC orders them by the numbers of their SSA names.
// The order of the cold release blocks proves the explicit call of finalize() before the delete: the null test of the
// delete is folded later, but it lowers the estimated frequency of the blocks of the destructor, so that they come
// after those of finalize(). Clearing the vectors with a library-like erase(begin(), end()) gives the first compare
// its order. Tried for the second: forms of both loops, layouts and destructors of the small pack, forms of the
// string release in the container header, and single optimization flags. Class views are partial.
// Round 8: a scratch copy with the original headers of libstdc++ 4.4.3 gives 12 swapped compares with clear() for all
// vectors, and the same two as here when the vectors of numbers are cleared with erase(begin(), end()). Which vectors
// use erase() changes the numbers, but the two compares stay swapped in every variant that has the other registers of
// retail. Three attempts in round 8.
#define GAME_INLINE_STRING_RELEASE
#include "../../src/game/core/LibraryContainers.h"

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
