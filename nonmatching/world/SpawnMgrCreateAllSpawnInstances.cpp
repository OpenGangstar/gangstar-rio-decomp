// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-copy-prop
// NONMATCHING: CreateAllSpawnInstances: size as in retail, 5 of 346 words differ, all in the second
// growth of a list: retail clears the stored byte count before the pointer when the length is 0, GCC
// after it, and one count uses r1 where GCC uses r0. Without -fno-tree-copy-prop (fitted) the
// increment of the outer loop moves to its end. The source pointer of the first copy is kept
// (moveRange), which gives the retail "add r7, r2, r3". Tried for the rest: 15 forms of the
// allocation and of the stores, 5 of the copy, 7 of the two loops; also "used" on each inline function,
// and the vector of SpawnMgr.h, which gives the right size but keeps the values in memory.
// SpawnMgr::CreateAllSpawnInstances, apart from SpawnMgr.cpp because it expands the growth of
// the library's vector in line. The class views are partial.
#include "../../src/game/core/LibraryContainers.h"

namespace Metatype {
enum Enum { UNKNOWN_0 };
}

namespace std {
// Copies a range to new storage and leaves the source at its end.
template <class T, class Alloc>
inline T *moveRange(T *&from, T *end, T *to, Alloc &allocator)
{
    for (; from != end; ++from, ++to)
        allocator.construct(to, *from);
    return to;
}

template <class T, class Alloc>
void vector<T, Alloc>::_M_insert_aux(iterator position, const T &value)
{
    if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
        this->_M_impl.construct(this->_M_impl._M_finish, *(this->_M_impl._M_finish - 1));
        ++this->_M_impl._M_finish;
        T copy = value;
        std::copy_backward(position.base(), this->_M_impl._M_finish - 2, this->_M_impl._M_finish - 1);
        *position = copy;
    } else {
        const size_t length = _M_check_len(size_t(1), "vector::_M_insert_aux");
        const size_t before = position - begin();
        T *newStart(this->_M_allocate(length));
        T *newFinish(newStart);
        this->_M_impl.construct(newStart + before, value);
        newFinish = 0;
        T *from = this->_M_impl._M_start;
        newFinish = moveRange(from, position.base(), newStart, this->_M_get_Tp_allocator());
        ++newFinish;
        newFinish = std::__uninitialized_copy_a(from, this->_M_impl._M_finish, newFinish,
                                                this->_M_get_Tp_allocator());
        std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
        this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
        this->_M_impl._M_start = newStart;
        this->_M_impl._M_finish = newFinish;
        this->_M_impl._M_end_of_storage = newStart + length;
    }
}
}

typedef std::vector<Metatype::Enum> MetatypeList;

// Retail calls this member.
namespace std {
template <> size_t MetatypeList::_M_check_len(size_t count, const char *message) const;
}

struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type;
    int unknown_14;
    unsigned long long typeFlags;
    bool isVehicle;
    MetatypeList variants;
    signed char unknown_30[2];
    unsigned char unknown_32;
    unsigned char unknown_33[5];
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    int getMetatypeCount() const { return metatypes.size(); }
    const MetatypeInfo &getMetatype(int metatype) const { return metatypes[metatype]; }

    unsigned char unknown_00[16];
    std::vector<MetatypeInfo> metatypes;
};

struct MetatypeSpawns {
    int metatype;
    int unknown_04;
    unsigned char unknown_08[28];
    int type;
    int unknown_28;
    int unknown_2c;
    bool hasVariants;
    int vehicleCount;
};

class SpawnMgr {
public:
    void CreateAllSpawnInstances();

    MetatypeList copCars[6];
    MetatypeList cops[6];
    void *chasedVehicle;
    int unknown_94;
    int forceRespawnTimer;
    bool isSpawning;
    bool isPaused;
    MetatypeSpawns spawns[1024];
};

void *CustomAlloc(size_t size, const char *file, int line, int hint);
inline void *operator new(size_t size, const char *file, int line, int hint) { return CustomAlloc(size, file, line, hint); }

class SpawnZoneTweaker {
public:
    SpawnZoneTweaker(SpawnMgr *manager);

    unsigned char unknown_00[96];
};

static SpawnZoneTweaker *sTweaker;

void SpawnMgr::CreateAllSpawnInstances()
{
    for (int i = 0; i < GameObjectManager::sGom.getMetatypeCount(); ++i) {
        const MetatypeInfo &info = GameObjectManager::sGom.getMetatype(i);
        spawns[i].unknown_04 = info.unknown_32;
        spawns[i].type = info.type;
        spawns[i].metatype = i;
        spawns[i].hasVariants = false;
        if (info.variants.size() == 0)
            continue;
        spawns[i].hasVariants = true;
        if (GameObjectManager::sGom.getMetatype(i).isVehicle) {
            for (int j = 0; j < info.variants.size(); ++j)
                copCars[info.variants[j]].push_back(static_cast<Metatype::Enum>(i));
        } else if (GameObjectManager::sGom.getMetatype(i).typeFlags & 2) {
            for (int j = 0; j < info.variants.size(); ++j)
                cops[info.variants[j]].push_back(static_cast<Metatype::Enum>(i));
        }
    }
    if (!sTweaker)
        sTweaker = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/SpawnPoint.cpp", 352, 1)
            SpawnZoneTweaker(this);
}
