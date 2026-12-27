// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-fre
// Removal of an environment zone, apart from EnvZoneMgr.cpp because it needs a fuller vector.
// Without the flag -fno-tree-fre, GCC exchanges the operands of one comparison in vector::_M_fill_insert.
// The flag is a means to reproduce the bytes, not evidence of the retail command line.
#define GAME_VECTOR_FILL
#include "../core/LibraryContainers.h"

class EnvZone {
public:
    void Deactivate(int fadeTime);
};

namespace std {

// Retail calls the shared copy here.
template <>
size_t vector<EnvZone *>::_M_check_len(size_t count, const char *message) const;

}

class EnvZoneMgr {
public:
    void Remove(EnvZone *zone);

private:
    unsigned char unknown_00[32];
    std::vector<EnvZone *> zones;
};

void EnvZoneMgr::Remove(EnvZone *zone)
{
    const unsigned int count = zones.size();
    for (unsigned int i = 0; i < count; ++i) {
        if (zones[i] == zone) {
            zone->Deactivate(0);
            zones[i] = zones[count - 1];
            zones.resize(count - 1);
            return;
        }
    }
}
