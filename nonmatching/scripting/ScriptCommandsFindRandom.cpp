// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param max-jump-thread-duplication-stmts=1
//
// ObjectFindRandom::update(), which is alone here because it needs a growing
// std::vector. ScriptCommands.h declares only the parts the other commands use.
//
// Differs: compiles to 924 bytes, retail has 920. The code that limits the new
// size of the vector is at the end of the function instead of in line, r7 and
// r8 are exchanged, and one comparison has its operands the other way round.
#include "../../src/game/scripting/ScriptCommands.h"

inline void *operator new(size_t, void *place, bool) throw() { return place; }

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

}

namespace {

// The objects that satisfy the search, with the parts of libstdc++'s vector
// that retail expands in place.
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
            if (!strstr(object->name.c_str(), unknown_10.c_str())
                && !(manager.HasAlias(object) && strstr(manager.GetAlias(object), unknown_10.c_str())))
                continue;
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
