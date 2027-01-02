// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=6
//
// Retail reached the unit growth limit here: it expands vector::size() and the string destructor
// in the loops only. The limit reproduces that.
#define GAME_VECTOR_GROWTH
#define GAME_INLINE_STRING_RELEASE
#define LIBRARY_CONTAINERS
#include "../../src/game/characters/CharacterInternal.h"

extern bool gDebugNPCToken;

static bool isMounted(const Character *character)
{
    return (character->vehicleFlags & 0x40) != 0;
}

// Difference: the size is right, the block order is not. Retail puts the test of vehicleFlags of the holder
// after the block that chooses a new holder, and the comparison of the two distances after the
// test of the number of holders. Tried: nested and chained forms, helpers for each condition, a
// switch, -fno-early-inlining, one helper for the whole decision to release, and separate
// conditions for the number of holders.
// Round 11: 4. Declaring start before choose gives the size and their registers. Tried without gain: forms of
// the release test, of the range test and of the last condition, a late helper for the latter.
// Round 21: 5 (212 forms), 466 instead of 412 of 478 instructions equal; the draft is one instruction short. Three
// causes of the block order were found. The prolong and expiry tests stand inside the last else. isDead() has its own
// if: a call inside || makes a join with an estimate of 50%, which made the blocks behind it too frequent. The test
// of vehicleFlags is in a function that is called once and so expanded late; its name is inferred. What is left: retail
// keeps an exit of its own for unknown_6de (release = 1, prolong = the value read), loads combatToken before the
// comparison of the two distances, and uses this instead of combatToken where the two are equal.
// Round 22: 6 (268 forms), 473 of 478 instructions equal, still one instruction short. Causes found:
// - combatToken is read into a local before the comparison with this; retail then uses this, not the local.
// - The result of the range test is assigned (release = a > b), so the local is read before the branch.
// - "ldrb ip; cmp ip, #0; moveq r6, #1": the pass uncprop replaces the 0 of a PHI by a name that is known to be 0,
//   but only by a name of the same variable. So the value of unknown_6de is assigned to prolong itself. With the type
//   bool the other edge is known to be 1 and retail's "mov ip, #1" disappears, so prolong is not a bool.
// What is left: unknown_6de is a bool in Character.h, and the conversion gives the compared value another name; that
// costs the three instructions of this exit. And "bne; ldr" after isCovered() is "ldreq; beq" here.
// A lead for the next round: build/workers/w01/r22/a6_12.cpp (1,928 bytes, 455 equal) has both right. It reads
// unknown_6de as unsigned char in the chain of the outer conditions (else if (!(prolong = ...))), keeps the range test in a flag
// of its own, far, and ends with if (far) / else if (this == holder && ...) / else if (now >= ...). What
// differs: the exit of the range test is not shared with the last condition, the test of isMeleeing stands one
// block too late, and one cmp in push_back() has exchanged operands.
//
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
    bool release = false;
    unsigned char prolong = 0;
    if (opponent->combatToken) {
        if (opponent->combatToken->isDead()) {
            release = true;
        } else if (opponent->combatToken->knockedOut || opponent->combatToken->isFallenDown
            || opponent->combatToken->unknown_77d || opponent->combatToken->unknown_77e) {
            release = true;
        } else {
            prolong = opponent->combatToken->unknown_6de;
            if (!prolong) {
                release = true;
            } else {
                prolong = 0;
                if (!opponent->combatToken->unknown_554 || isMounted(opponent->combatToken)) {
                    // Released when out of range, if this character is closer relative to the range of its weapon.
                    const float distance = opponent->combatToken->GetPosition().getDistanceFromSQ(opponent->GetPosition());
                    const float range = opponent->combatToken->getMaxSweetSpotWeaponRange(opponent)
                        * opponent->combatToken->getMaxSweetSpotWeaponRange(opponent);
                    if (range > 0.0f) {
                        if (distance > range) {
                            const float ownDistance = GetPosition().getDistanceFromSQ(opponent->GetPosition());
                            const float ownRange = getMaxSweetSpotWeaponRange(opponent) * getMaxSweetSpotWeaponRange(opponent);
                            release = distance / range > ownDistance / ownRange;
                        }
                    }
                }
            }
            const Character *const holder = opponent->combatToken;
            if (!release && this == holder) {
                if (isMeleeing)
                    prolong = 1;
                else if (unknown_554 && !isCovered())
                    prolong = 1;
            }
            if (!release && !prolong && now >= opponent->combatTokenId && (opponent->tokenHolders.size() > 1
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
