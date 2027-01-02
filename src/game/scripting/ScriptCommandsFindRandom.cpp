// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param max-jump-thread-duplication-stmts=1
//
// ObjectFindRandom::update(), which is alone here because it needs a growing
// std::vector. ScriptCommands.h declares only the parts the other commands use.
//
// The limit for jump threading is fitted: only the matching bytes support it.
#include "ScriptCommands.h"

inline void *operator new(size_t, void *place, bool) throw() { return place; }

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

}

// The library's vector with the members that retail expands in place. The name
// of this class is inferred.
template <class T> class GrowingVector : public std::vector<T, GameAllocator<T> > {
public:
    using std::vector<T, GameAllocator<T> >::start;
    using std::vector<T, GameAllocator<T> >::finish;
    using std::vector<T, GameAllocator<T> >::endOfStorage;
    using std::vector<T, GameAllocator<T> >::size;

    ~GrowingVector() { release(); }

    int count() const { return finish - start; }
    void push_back(T value)
    {
        if (finish != endOfStorage) {
            construct(finish, value);
            ++finish;
        } else {
            grow(finish, value);
        }
    }

private:
    static const size_t MAX_SIZE = 0x3fffffff;

    static void construct(T *place, const T &value) { ::new (place, true) T(value); }
    static size_t limited(size_t size) { return size > MAX_SIZE ? MAX_SIZE : size; }
    static const size_t &max(const size_t &a, const size_t &b) { return a < b ? b : a; }
    void release()
    {
        if (start)
            CustomFree(start, 0);
    }
    size_t grownSize(size_t added) const
    {
        if (MAX_SIZE - size() < added)
            std::__throw_length_error("vector::_M_insert_aux");
        const size_t length = size() + max(size(), added);
        return length >= size() ? limited(length) : MAX_SIZE;
    }
    void grow(T *position, const T &value)
    {
        const size_t length = grownSize(1);
        const size_t before = position - start;
        T *const newStart = length ? static_cast<T *>(CustomAlloc(length * sizeof(T))) : 0;
        construct(newStart + before, value);
        T *newFinish = newStart;
        T *from = start;
        for (; from != position; ++from, ++newFinish)
            construct(newFinish, *from);
        ++newFinish;
        T *const last = finish;
        if (from != last) {
            T *next = from;
            do {
                construct(newFinish, *next);
                ++newFinish;
                ++next;
            } while (next != last);
        }

        release();
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }
};

// Stands for a shared copy of push_back(), as retail has one for this vector at
// 0x48cc64. It makes GCC expand push_back() only after it has estimated the
// branches of update(). The failed check of the size then does not count as a
// second exit of the loop, which gives the registers of retail. No function of
// retail shows that the original file had such a declaration.
extern template void GrowingVector<LevelObject *>::push_back(LevelObject *);

namespace ScriptCommands {

bool ObjectFindRandom::update(int elapsed)
{
    GrowingVector<LevelObject *> found;
    const vec3 position = Player::s_player->GetPosition();
    const bool character = unknown_14 == 16 || unknown_14 == 23;
    for (LevelObject *object = GameObjectManager::sGom.GetFirst(character ? 2 : 0); object; object = object->next) {
        if (unknown_14 != object->type->kind)
            continue;
        const float distance = (object->GetPosition() - position).getLengthSQ();
        if (!(unknown_0c >= distance))
            continue;
        if (unknown_10.size() != 0) {
            const GameObjectManager &manager = GameObjectManager::sGom;
            manager.GetAlias(object);
            if (!strstr(object->name.c_str(), unknown_10.c_str())) {
                if (!manager.HasAlias(object))
                    continue;
                if (!strstr(manager.GetAlias(object), unknown_10.c_str()))
                    continue;
            }
        }
        found.push_back(object);
    }
    bool any = false;
    if (found.count() != 0) {
        LevelObject *chosen = found[lrand48() % found.size()];
        GameObjectManager::sGom.MakeAlias(unknown_08.c_str(), chosen);
        any = true;
    }
    return any;
}

}
