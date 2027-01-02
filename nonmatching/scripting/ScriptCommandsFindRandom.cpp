// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param max-jump-thread-duplication-stmts=1
//
// ObjectFindRandom::update(), which is alone here because it needs a growing
// std::vector. ScriptCommands.h declares only the parts the other commands use.
//
// Differs: same size (920 bytes); 9 of 230 words differ, first at +0x34. r7 and
// r8 are exchanged between the offset of sGom and the address of the temporary
// position, and the comparison before the second copy loop has its operands the
// other way round. The two separate continue statements are necessary: one
// condition with && lowers the estimated frequency of the insertion and moves the
// limit for the new size to the end of the function (924 bytes). Tried: about
// 100 forms of the conditions, of the copy loops and of the use of sGom.
// Round 12, six attempts (limit reached), none closer. The growth of the vector written as in
// src/game/core/LibraryContainers.h gives the same two differences, so the class below is not their cause. The offset of
// sGom needs more weighted references than the address of the temporary: 143 against 276 in the closest predicate form,
// 122 against 174 here. That means about half of the objects of the right kind reach the block for a name that is not
// empty, or fewer objects have the right kind. Forms tried: seven shapes of the kind and distance tests with six of the
// name test (42); the whole condition as one predicate with values (44) or the data by reference (18); small predicates
// inside && (36; an early return for the kind doubles the weight of the temporary); nine loop forms (27).
#include "../../src/game/scripting/ScriptCommands.h"

inline void *operator new(size_t, void *place, bool) throw() { return place; }

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

}

namespace {

// The objects that satisfy the search, with the parts of libstdc++'s vector
// that retail expands in place.
// Cause of the exchange of r7 and r8: the address of the temporary has a reference frequency of about 173, the offset
// of the global about 122, and the higher one gets the register first. Retail needs a higher estimate for the block
// that handles a name that is not empty (here 50 % times 29 %).
class FoundObjects : public std::vector<LevelObject *, GameAllocator<LevelObject *> > {
public:
    ~FoundObjects() { release(); }

    int count() const { return finish - start; }
    void push_back(LevelObject *object)
    {
        if (finish != endOfStorage) {
            construct(finish, object);
            ++finish;
        } else {
            grow(finish, object);
        }
    }

private:
    static const size_t MAX_SIZE = 0x3fffffff;

    static void construct(LevelObject **place, LevelObject *const &object) { ::new (place, true) (LevelObject *)(object); }
    static LevelObject **copyFor(LevelObject **from, LevelObject **to, LevelObject **result)
    {
        for (; from != to; ++from, ++result)
            construct(result, *from);
        return result;
    }
    static LevelObject **copy(LevelObject **from, LevelObject **to, LevelObject **result)
    {
        if (from != to) {
            do {
                construct(result, *from);
                ++result;
                ++from;
            } while (from != to);
        }
        return result;
    }

    static const size_t &min(const size_t &a, const size_t &b) { return b < a ? b : a; }
    static size_t limited(size_t a) { return a > MAX_SIZE ? MAX_SIZE : a; }
    size_t max_size() const { return MAX_SIZE; }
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
    void grow(LevelObject **position, LevelObject *const &object)
    {
        const size_t length = grownSize(1);
        const size_t before = position - start;
        LevelObject **const newStart = length ? static_cast<LevelObject **>(CustomAlloc(length * sizeof(LevelObject *))) : 0;
        construct(newStart + before, object);
        LevelObject **newFinish = newStart;
        LevelObject **from = start;
        if (from != position) {
            do {
                construct(newFinish, *from);
                ++newFinish;
                ++from;
            } while (from != position);
        }
        ++newFinish;
        newFinish = copyFor(from, finish, newFinish);

        release();
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }
};

}

namespace ScriptCommands {

bool ObjectFindRandom::update(int elapsed)
{
    FoundObjects found;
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
