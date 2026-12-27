// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Loader of the level of detail records.

#define GAME_LIBRARY_CONTAINERS
#include "GameObjectManager.h"
#include "../core/StructsPerfProfile.h"

namespace std {

template <class Container>
class back_insert_iterator {
public:
    explicit back_insert_iterator(Container &container) : container(&container) {}

protected:
    Container *container;
};

template <class Container>
inline back_insert_iterator<Container> back_inserter(Container &container)
{
    return back_insert_iterator<Container>(container);
}

// Retail calls the shared copies.
template <>
void vector<Structs::LodDesc>::resize(size_t count, Structs::LodDesc value);
template <>
back_insert_iterator<vector<Structs::LodDesc> > copy(vector<Structs::LodDesc>::iterator first,
                                                     vector<Structs::LodDesc>::iterator last,
                                                     back_insert_iterator<vector<Structs::LodDesc> > result);

}

extern Structs::PerfProfile *gPhonePerf;

void GameObjectManager::LoadLodDesc()
{
    ResStream buffer("./lod.gmap", 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    lodProfiles.resize(stream.ReadInt());
    for (int i = 0; i < lodProfiles.size(); ++i) {
        stream.ReadInt();
        lodProfiles[i].Read(stream);
    }
    unknown_c0.reserve(lodProfiles.size());
    std::copy(lodProfiles.begin(), lodProfiles.end(), std::back_inserter(unknown_c0));
    OverrideLodDesc(gPhonePerf->lodOverrides);
}
