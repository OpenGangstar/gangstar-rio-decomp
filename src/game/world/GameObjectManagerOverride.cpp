// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=47
// The inlining limits are fitted and stand for the size of retail's larger source file: without them
// GameObjectManager::OverrideLodDesc() has 876 bytes in place of 988.
// Replaces the distances of the level of detail records with those of a performance profile.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#define GAME_VECTOR_RESERVE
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
void vector<Structs::LodDesc>::reserve(size_t count);
template <>
back_insert_iterator<vector<Structs::LodDesc> > copy(vector<Structs::LodDesc>::iterator first,
                                                     vector<Structs::LodDesc>::iterator last,
                                                     back_insert_iterator<vector<Structs::LodDesc> > result);
template <>
back_insert_iterator<vector<float> > copy(vector<float>::iterator first, vector<float>::iterator last,
                                          back_insert_iterator<vector<float> > result);

}

namespace Structs {
inline LodDesc::~LodDesc() {}
}

// Retail copies with the iterators of a vector that is not constant.
static inline Structs::ALodOverride &getOverride(const std::vector<Structs::ALodOverride> &overrides, int index)
{
    return const_cast<Structs::ALodOverride &>(overrides[index]);
}

void GameObjectManager::OverrideLodDesc(const std::vector<Structs::ALodOverride> &overrides)
{
    if (!unknown_c0.empty()) {
        lodProfiles.clear();
        lodProfiles.reserve(unknown_c0.size());
        std::copy(unknown_c0.begin(), unknown_c0.end(), std::back_inserter(lodProfiles));
    }
    for (int i = 0; i < overrides.size(); ++i) {
        std::vector<Structs::LodDesc>::iterator lod = lodProfiles.begin();
        for (; lod != lodProfiles.end(); ++lod) {
            if ((*lod).name == overrides[i].name) {
                (*lod).unknown_14.clear();
                (*lod).unknown_14.reserve(getOverride(overrides, i).unknown_04.size());
                std::copy(getOverride(overrides, i).unknown_04.begin(), getOverride(overrides, i).unknown_04.end(),
                          std::back_inserter((*lod).unknown_14));
                (*lod).unknown_20.clear();
                (*lod).unknown_20.reserve(getOverride(overrides, i).unknown_10.size());
                std::copy(getOverride(overrides, i).unknown_10.begin(), getOverride(overrides, i).unknown_10.end(),
                          std::back_inserter((*lod).unknown_20));
                break;
            }
        }
    }
}

// The library functions of vector<float> are part of the retail unit. Their calls of size() decide
// which reserve() keeps its own call.
template class std::vector<float>;
