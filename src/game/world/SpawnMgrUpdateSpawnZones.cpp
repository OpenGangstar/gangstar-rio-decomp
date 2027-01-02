// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// SpawnMgr::UpdateSpawnZones tells the zones that come into view or leave it, and lets each metatype of the new wanted level spawn.
// The searches have named results: GCC then keeps the separate stepped pointers of the zone loops.
#include "SpawnMgr.h"

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn));
template <class T>
inline const T &max(const T &a, const T &b)
{
    if (a < b)
        return b;
    return a;
}

// The library's check of a vector's new length. It stands here because other users of SpawnMgr.h match only with a call of it.
// Fitted: the library has size() in both overflow tests too. Written out, they give the exact registers in UpdateSpawnZones.
template <class T>
inline size_t vector<T *, GameAllocator<T *> >::_M_check_len(size_t count, const char *message) const
{
    if (size_t(-1) / sizeof(T *) - size_t(impl.finish - impl.start) < count)
        __throw_length_error(message);
    const size_t length = size() + std::max(size(), count);
    return (length < size_t(impl.finish - impl.start) || length > size_t(-1) / sizeof(T *)) ? size_t(-1) / sizeof(T *) : length;
}

// The library's resize(). UpdateSpawnZones empties its list with resize(0), where the growth is dead code.
template <class T>
inline void vector<T *, GameAllocator<T *> >::resize(size_t count, T *value)
{
    if (count < size()) {
        destroy(impl.start + count, impl.finish);
        impl.finish = impl.start + count;
    } else {
        _M_fill_insert(end(), count - size(), value);
    }
}

template <class T>
inline void vector<T *, GameAllocator<T *> >::fillNew(T **place, size_t count, T *const &value)
{
    for (; count > 0; --count, ++place)
        Base::construct(place, value);
}

template <class T>
inline void vector<T *, GameAllocator<T *> >::fill(T **first, T **last, T *const &value)
{
    for (; first != last; ++first)
        *first = value;
}

template <class T>
inline void vector<T *, GameAllocator<T *> >::_M_fill_insert(iterator position, size_t count, T *const &value)
{
    if (count != 0) {
        if (size_t(impl.endOfStorage - impl.finish) >= count) {
            T *copied = value;
            const size_t after = end() - position;
            T **const oldFinish = impl.finish;
            if (after > count) {
                Base::copy(impl.finish - count, impl.finish, impl.finish);
                impl.finish += count;
                copy_backward(position.base(), oldFinish - count, oldFinish);
                fill(position.base(), position.base() + count, copied);
            } else {
                fillNew(impl.finish, count - after, copied);
                impl.finish += count - after;
                Base::copy(position.base(), oldFinish, impl.finish);
                impl.finish += after;
                fill(position.base(), oldFinish, copied);
            }
        } else {
            const size_t length = _M_check_len(count, "vector::_M_fill_insert");
            const size_t before = position - begin();
            T **const newStart = this->allocate(length);
            fillNew(newStart + before, count, value);
            T **newFinish = Base::copy(impl.start, position.base(), newStart);
            newFinish += count;
            newFinish = Base::copy(position.base(), impl.finish, newFinish);
            destroy(impl.start, impl.finish);
            release(impl.start, impl.endOfStorage - impl.start);
            impl.start = newStart;
            impl.finish = newFinish;
            impl.endOfStorage = newStart + length;
        }
    }
}
}

inline size_t GameObjectManager::getMetatypeSize() const
{
    return metatypes.size();
}

// The wanted levels of a metatype, a vector of int in retail.
class LevelList : protected std::_Vector_base<int, GameAllocator<int> > {
public:
    typedef __gnu_cxx::__normal_iterator<int *, LevelList> iterator;

    iterator begin() { return iterator(impl.start); }
    iterator end() { return iterator(impl.finish); }
};

class WantedLevelManager {
public:
    WantedLevelManager();

    // Stand-in: used stands for the other callers of getInstance() in the retail unit, among them SpawnMgr::Update. With more
    // than one caller GCC expands it late.
    static __attribute__((used)) WantedLevelManager *getInstance()
    {
        if (!sWlm)
            sWlm = new ("../../sources/Game/AI/WantedLevelManager.h", 133, 1) WantedLevelManager();
        return sWlm;
    }
    int getLevel() const { return level; }

private:
    static WantedLevelManager *sWlm;

    unsigned char unknown_00[4];
    int level;
    unsigned char unknown_08[120];
};

class SpawnMetatype {
public:
    void Grab(SpawnZone *zone);
    void Drop();
};

template <class Iterator> inline int distanceOf(const Iterator &last, const Iterator &first)
{
    return last.base() - first.base();
}

template <class Iterator, class T>
Iterator findUnrolled(Iterator first, Iterator last, const T &value, std::random_access_iterator_tag)
{
    int trips = distanceOf(last, first) >> 2;
    for (; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (distanceOf(last, first)) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

template <class Iterator, class T> inline Iterator findObject(Iterator first, Iterator last, const T &value)
{
    return findUnrolled(first, last, value, std::random_access_iterator_tag());
}

typedef std::vector<SpawnZone *, GameAllocator<SpawnZone *> > Zones;
typedef LevelList Levels;
// Stand-in: keeps the difference of the zone iterators out of the early inliner; GCC still expands it later.
extern template int distanceOf(const Zones::iterator &, const Zones::iterator &);


void SpawnMgr::UpdateSpawnZones(int)
{
    Zones &zones = visibleZones;
    zones.resize(0);
    GetVisibleSpawnZones(zones);
    for (size_t i = 0; i < visibleZones.size(); ++i) {
        SpawnZone *const zone = visibleZones[i];
        Zones::iterator found = findObject(zonesInRange.begin(), zonesInRange.end(), zone);
        if (found == zonesInRange.end())
            zone->notifyInRange();
    }
    for (size_t i = 0; i < zonesInRange.size(); ++i) {
        SpawnZone *const zone = zonesInRange[i];
        Zones::iterator found = findObject(visibleZones.begin(), visibleZones.end(), zone);
        if (found == visibleZones.end())
            zone->notifyOutOfRange();
    }
    zonesInRange = visibleZones;

    const int level = WantedLevelManager::getInstance()->getLevel();
    if (wantedLevel != level) {
        for (int i = 0; i < GameObjectManager::sGom.getMetatypeSize(); ++i) {
            Levels &levels = reinterpret_cast<Levels &>(const_cast<MetatypeInfo &>(
                GameObjectManager::sGom.getMetatype(i)).variants);
            // The searched level as a value of its own sets the order of one comparison in the assignment above.
            const int wanted = level;
            Levels::iterator found = findObject(levels.begin(), levels.end(), wanted);
            if (found != levels.end())
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Grab(0);
        }
        for (int i = 0; i < GameObjectManager::sGom.getMetatypeSize(); ++i) {
            Levels &levels = reinterpret_cast<Levels &>(const_cast<MetatypeInfo &>(
                GameObjectManager::sGom.getMetatype(i)).variants);
            Levels::iterator found = findObject(levels.begin(), levels.end(), wantedLevel);
            if (found != levels.end())
                reinterpret_cast<SpawnMetatype *>(&spawns[i])->Drop();
        }
        wantedLevel = level;
    }
}
