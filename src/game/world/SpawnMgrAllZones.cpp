// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Separate from SpawnMgrZones.cpp because retail inlined the iterator difference
// here and calls it in the other functions.

#include "SpawnMgr.h"

namespace __gnu_cxx {
// The attribute delays the inlining until after the early optimizations, as the
// many callers of this function do in retail.
template <typename Iterator, typename Container>
__attribute__((used)) inline typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right)
{
    return left.base() - right.base();
}
}

void SpawnMgr::GetAllSpawnZones(std::vector<SpawnZone *, GameAllocator<SpawnZone *> > &result)
{
    for (std::vector<SpawnZone *, GameAllocator<SpawnZone *> >::iterator zone = zones.begin();; ++zone) {
        if (zone == zones.end())
            return;
        result.append(*zone);
    }
}
