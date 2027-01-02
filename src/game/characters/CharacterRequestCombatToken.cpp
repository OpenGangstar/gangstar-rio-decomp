// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=6
//
// Retail reached the unit growth limit here: it expands vector::size() and the string destructor
// in the loops only. The limit reproduces that.
//
// What the exact code depends on:
// - isDead() has its own if. Inside the || it makes a join with an estimate of 50 percent, and the blocks behind become
//   too frequent.
// - prolong first takes the value of unknown_6de. In the exit for that test retail keeps the value read as the 0 of
//   prolong, which GCC does only if both are the same variable. With the type bool it would know the other value
//   too, and retail's "mov ip, #1" would be missing. The field is a bool in Character.h, and the conversion
//   would give the compared value another name, hence the cast to a reference.
// - combatToken is read into a local before it is compared with this.
// - isMounted() is called once and so expanded late. Its name is inferred.
// - The order of the operands in "finish != end_of_storage" of push_back(): folding puts the lower SSA name first, and the names
//   come from the list of released names. See _M_insert_aux() below.
#define GAME_VECTOR_GROWTH
#define GAME_INLINE_STRING_RELEASE
#define LIBRARY_CONTAINERS
#include "CharacterInternal.h"

namespace std {
// push_back() has already tested for free room, so the first branch leaves no code, but its stores count for the
// released SSA names. It holds only the insertion at the end, the one case that push_back() needs. The empty
// loop over the old items counts in the same way.
template <>
inline void vector<Character *>::_M_insert_aux(iterator position, Character *const &value)
{
    if (this->_M_impl._M_finish != this->_M_impl._M_end_of_storage) {
        this->_M_impl.construct(this->_M_impl._M_finish, value);
        ++this->_M_impl._M_finish;
    } else {
        const size_t length = _M_check_len(size_t(1), "vector::_M_insert_aux");
        const size_t before = position - begin();
        Character **newStart(this->_M_allocate(length));
        Character **newFinish(newStart);
        this->_M_impl.construct(newStart + before, value);
        newFinish = 0;
        newFinish = std::__uninitialized_copy_a(this->_M_impl._M_start, position.base(), newStart, this->_M_get_Tp_allocator());
        ++newFinish;
        newFinish = std::__uninitialized_copy_a(position.base(), this->_M_impl._M_finish, newFinish, this->_M_get_Tp_allocator());
        for (Character **item = this->_M_impl._M_start; item != this->_M_impl._M_finish; ++item)
            this->_M_get_Tp_allocator().destroy(item);
        this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
        this->_M_impl._M_start = newStart;
        this->_M_impl._M_finish = newFinish;
        this->_M_impl._M_end_of_storage = newStart + length;
    }
}
} // namespace std

extern bool gDebugNPCToken;

static bool isMounted(const Character *character)
{
    return (character->vehicleFlags & 0x40) != 0;
}

// The target hands its token to one of the characters that want to attack it. combatTokenId is the
// time until which the holder keeps the token.
void Character::requestCombatToken()
{
    if (!target || !target->isHuman())
        return;
    if ((vehicleFlags & 0x40) && !isStopped())
        return;
    if (!unknown_6de)
        return;

    Character *opponent = static_cast<Character *>(target);
    const unsigned int now = currentTime();
    unsigned char prolong = 0;
    bool release = false;
    if (opponent->combatToken) {
        if (opponent->combatToken->isDead()) {
            release = true;
        } else if (opponent->combatToken->knockedOut || opponent->combatToken->isFallenDown
            || opponent->combatToken->unknown_77d || opponent->combatToken->unknown_77e) {
            release = true;
        } else if (!(prolong = reinterpret_cast<const unsigned char &>(opponent->combatToken->unknown_6de))) {
            release = true;
        } else {
            prolong = 0;
            bool far = false;
            if (!opponent->combatToken->unknown_554 || isMounted(opponent->combatToken)) {
                // Released when out of range, if this character is closer relative to the range of its weapon.
                const float distance = opponent->combatToken->GetPosition().getDistanceFromSQ(opponent->GetPosition());
                const float range = opponent->combatToken->getMaxSweetSpotWeaponRange(opponent)
                    * opponent->combatToken->getMaxSweetSpotWeaponRange(opponent);
                if (range > 0.0f) {
                    if (distance > range) {
                        const float ownDistance = GetPosition().getDistanceFromSQ(opponent->GetPosition());
                        const float ownRange = getMaxSweetSpotWeaponRange(opponent) * getMaxSweetSpotWeaponRange(opponent);
                        far = distance / range > ownDistance / ownRange;
                    }
                }
            }
            const Character *const holder = opponent->combatToken;
            // This is a hint, the only one in the function. It marks the jump as rare, which puts the shared block that sets
            // release behind the test of the token holders, as in retail; it changes nothing else. Natural forms that
            // failed: the test reversed or nested, release tested itself, a function with early returns,
            // a pointer that is cleared when out of range, and an integer or enum state instead of the flag.
            if (__builtin_expect(far, 0))
                release = true;
            else if (this == holder && (isMeleeing || (unknown_554 && !isCovered())))
                prolong = 1;
            else if (now >= opponent->combatTokenId && (opponent->tokenHolders.size() > 1
                || (!opponent->tokenHolders.empty() && opponent->tokenHolders[0] != opponent->combatToken)))
                release = true;
        }
    }

    bool add = false;
    if (this != opponent->combatToken) {
        add = true;
        for (int i = 0; i < opponent->tokenHolders.size(); ++i) {
            if (this == opponent->tokenHolders[i]) {
                add = false;
                break;
            }
        }
    }

    if (release) {
        for (int i = 0; i < opponent->tokenHolders.size(); ++i) {
            if (opponent->tokenHolders[i] == opponent->combatToken) {
                if (i != opponent->tokenHolders.size() - 1)
                    opponent->tokenHolders[i] = opponent->tokenHolders[opponent->tokenHolders.size() - 1];
                opponent->tokenHolders._M_erase_at_end(&opponent->tokenHolders.back()); // pop_back()
                opponent->combatToken = 0;
            }
        }
    }

    bool start = false;
    bool choose = false;
    if (!opponent->combatToken) {
        choose = true;
        if (opponent->combatTokenId == 0)
            start = true;
    }
    if (gDebugNPCToken && (start || add || choose)) {
        // The arguments of a debug message that retail compiled out.
        EngineString name = opponent->getIdString();
        EngineString own = getIdString();
    }
    if (start)
        opponent->combatTokenId = now;
    if (prolong)
        opponent->combatTokenId = now + 3000;
    if (add)
        opponent->tokenHolders.push_back(this);
    if (choose) {
        if (opponent->tokenHolders.empty())
            choose = false;
        else
            opponent->setCombatToken(opponent->tokenHolders[lrand48() % opponent->tokenHolders.size()], now + 3000);
    }
    if (gDebugNPCToken && (start || add || choose)) {
        if (choose)
            opponent->combatToken->getIdString();
        for (int i = 0; i < opponent->tokenHolders.size(); ++i)
            opponent->tokenHolders[i]->getIdString();
    }
}
