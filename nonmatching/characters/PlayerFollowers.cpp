// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: addFollower: 860 of 832 bytes: retail keeps setFollowTarget inside its loop and puts the
// growing half of push_back behind the messages for the Xperia, so it expected other branches.
// Tried: hints on both conditions (840 bytes), continue in the loop, a limit for the inliner,
// -fno-guess-branch-probability and -fno-early-inlining, and three forms of the length check.
//
// Player::addFollower, apart from the rest of the class because it needs the growing half of the vector.

#include "../../src/game/characters/PlayerTypes.h"

void *CustomAlloc(unsigned int size);
inline void *operator new(unsigned int, void *place) throw() { return place; }

namespace glf {
class App {
public:
    static App *GetInstance();
    bool isXperia() const;
};
}

extern bool isFlagPowerAOnPlayer;

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

template <class T>
inline const T &min(const T &a, const T &b)
{
    return b < a ? b : a;
}

// The parts of libstdc++'s vector that append an element, in the shape of GCC 4.4.
template <class T>
inline T *copyRange(T *first, T *last, T *result)
{
    for (; first != last; ++first, ++result)
        ::new (result) T(*first);
    return result;
}

template <class T>
inline T *allocateRange(unsigned int count)
{
    return count != 0 ? static_cast<T *>(CustomAlloc(count * sizeof(T))) : 0;
}

template <class T>
inline void deallocateRange(T *memory)
{
    if (memory)
        CustomFree(memory, 0);
}

template <class Vector>
inline unsigned int maximumSize(const Vector &)
{
    return 0x3fffffff;
}

template <class Vector>
inline unsigned int checkedLength(const Vector &list, unsigned int count, const char *message)
{
    if (maximumSize(list) - list.size() < count)
        __throw_length_error(message);
    const unsigned int length = list.size() + std::max(list.size(), count);
    return length < list.size() ? maximumSize(list) : std::min(length, maximumSize(list));
}

template <class T, class Allocator>
inline void appendGrowing(vector<T, Allocator> &list, T *position, const T &value)
{
    const unsigned int length = checkedLength(list, 1, "vector::_M_insert_aux");
    const unsigned int before = position - list.start;
    T *newStart = allocateRange<T>(length);
    T *newFinish = newStart;
    ::new (newStart + before) T(value);
    newFinish = copyRange(list.start, position, newStart);
    ++newFinish;
    newFinish = copyRange(position, list.finish, newFinish);
    deallocateRange(list.start);
    list.start = newStart;
    list.finish = newFinish;
    list.endOfStorage = newStart + length;
}

template <class T, class Allocator>
inline void vector<T, Allocator>::push_back(const T &value)
{
    if (finish != endOfStorage) {
        ::new (finish) T(value);
        ++finish;
    } else {
        appendGrowing(*this, finish, value);
    }
}

}

// A full group sends its last member away before the new one joins.
void Player::addFollower(Character *follower)
{
    if (followerCount >= maxTotalFollowers) {
        for (int i = 0; i < follower->level; ++i) {
            if (maxFollowers[i] < followers[i].size())
                followers[i].back()->setFollowTarget(0);
        }
    }
    if (!s_followerTutorial) {
        if (MenuMgr::getInstance()->textLayout) {
            if (Application::s_application->getPowerAConnected()) {
                MenuMgr::getInstance()->textLayout->showTutorial(12604, 12940, 0);
            } else if (!isFlagPowerAOnPlayer) {
                if (glf::App::GetInstance()->isXperia())
                    MenuMgr::getInstance()->textLayout->showTutorial(12604, 12912, 0);
                else
                    MenuMgr::getInstance()->textLayout->showTutorial(12604, 12605, 0);
            }
            isFlagPowerAOnPlayer = false;
        }
        s_followerTutorial = true;
    }
    followers[follower->level].push_back(follower);
    ++followerCount;
}
