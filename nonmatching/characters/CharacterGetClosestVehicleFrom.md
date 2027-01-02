# Character::getClosestVehicleFrom, matched in round 37

The function is in `src/game/characters/CharacterGetClosestVehicleFrom.cpp`. The rest of this file is the history of the attempts.

The draft is in `Character.cpp`; the best copy has 34 of 220 different words: r1 and r2 of `begin` (group) and `doorCount` are exchanged.
The allocator colours the heavier value first, and that one gets r2: `begin` weighs 1,580, `doorCount` 820, `end` 740.

- Retail's order needs `begin` between 740 and 820. Its uses in the first test alone weigh about 800, so retail probably splits
  it after that test or has colder blocks behind it. None of about 700 stored older forms has the pair right.
- Rounds 20 and 21 (w02), 4 attempts: late templates (31), own variables (35), iterator and pointer types (47), const iterators (8).
- Round 23 (w02), 1 attempt: `isCop()` or the draft's helper at each of the four tests (33 forms): the same 34 words or more.
- Round 22 (w02), 1 attempt: the group as a real vector, for both reads or for one (13 forms, 2 did not compile): 876 to 912 bytes, not closer.
- Round 33 (w03), 3 attempts, no gain. Behind each of the 69 `src/game/characters/Character*.cpp` files (one did not compile): 59 give the
  same 34 words, the others are worse, so no neighbour there changes the numbering. Helpers for the driver, the group of the character and
  the last test, early and late, and nested or separate tests (20 forms, 2 did not compile): 34 words or more.
  Both weights follow the same estimates, and the only test of 50 percent near them (`unoccupied`) guards only one of the
  ways to the second use of `begin`; the vehicles without a driver reach that use without it.
- Round 34 (w03), 1 attempt (24 forms: six of the test for the police, four of the test for a driver): 34 words or more. The sums of
  `build/shared/colour.py` are 130 for `begin`, 82 for `doorCount` and 74 for `end`. `begin` has the same references as `end` and the two
  reads through it as well, about 28 each. Retail's order `doorCount`, `begin`, `end` therefore needs reads that weigh 8 or less together,
  which no estimate gives. So retail has two variables for `begin`; changes of the estimates alone cannot help.
- Round 35 (w03), 5 attempts (2, 6, 6, 28 and 42 forms; 16 of the 28 compiled only after a correction), still 34 words.
  - Correction to round 34: `build/shared/colour.py` takes frequencies from the wrong blocks here. The memory costs in the IRA dump, divided
    by 10, are `begin` 158, `doorCount` 82 and `end` 74, so the two reads weigh 42 each. The order, and so the conclusion, stays.
  - In the last test of the character's group retail compares `end` with `begin` (`cmp ip, r1`), everywhere else `begin` with `end`. Of the
    forms tried, only the difference of the two as byte pointers gives that order. Exchanged operands, other pointer types and `int` casts
    do not, and `size()` has 884 or 888 bytes.
  - The estimates can come closer. `if (!occupied || (!isCopKind(metatype) && !unoccupied && driver is not the player))` around the rest
    gives 125, 82 and 41, and 120 with the byte pointers, but moves blocks (89 words). Two separate tests of `occupied` give 138, 82 and 68
    (36 words). Helpers for `occupied` or for the whole decision give 119 words or more, or 872 bytes.
- Round 35 (w15), 6 attempts (6, 10, 10, 15, 18 and 8 forms). The draft keeps its 34 words; a form with 44 words is closer in its causes.
  - Which key is true: in the region of the loop `begin` has the sum 130, `doorCount` 82 and `end` 74. The memory cost of `begin` is 158,
    because it is also the base address of two loads (28 more). Both keys give the same order here. The 158 and 42 under "Correction to
    round 34" are therefore not the sum, and the numbers of round 34 were right.
  - Retail does not need two variables for `begin`. Its order is `groups` (r3), `doorCount` (r2), `begin` (r1), `end` (ip), and it needs a
    larger sum for `doorCount`, not a smaller one for `begin`. Here the whole test of the kind of vehicle goes through one merged value.
    GCC threads the jumps through it later and takes 267 of 660 from the block of `doorCount`. Without that, the sums of `groups`,
    `doorCount` and `begin` are nearly equal at every scale.
  - Own variables for `begin` and `end` (53 or 62 words), and other pointer types for them as a diagnosis: GCC still joins the values.
  - Kind of vehicle in separate tests: `begin` gets r1 and `end` ip. Tests for 7 and 6 side by side without the merged value become one
    range test (876 bytes). Three tests of their own keep both, but `doorCount` then has 342 or 393 and the block of `taggedBy` moves
    (108 words).
  - Best form: `if ((isActor() && not the last vehicle) || type == 7) continue;`, then `if (type == 6) continue;`, and inside
    `if (occupied)` one `continue` each for the police, for `unoccupied` and for the player as driver. It has 880 bytes, retail's blocks, r1
    and ip, and also retail's compare of `end` with `begin`. Its 44 words come from r2 and r3, which are exchanged between `groups` and
    `doorCount`: the sums are 96 and 97, `begin` has 95. With equal sums `groups` goes first (seen with a switch, 76 and 76).
  - Other forms of the test of `field_184` and `isDead()` on that base: the same 44 words, or 64 and 68 with moved blocks.
  - Not tried on that base: other forms of the first test (`isVehicle()` and `isDead()`), which also sets the scale.
- Round 36 (w15), 6 attempts (8, 30, 28, 32, 16 and 42 forms): 34 words to 1. The draft in `Character.cpp` is unchanged; the form is below.
  - What is left: the compare at the merge (+0x170) is `cmp ip, r1` in retail and `cmp r1, ip` here.
  - With equal sums `groups` goes before `doorCount`, because its allocno number is lower, and `begin` also goes before `doorCount`. So
    `groups` has to reach the sum of `doorCount`, and `begin` has to stay below it.
  - The sums follow from the frequency T of the block that loads `doorCount`. The first test gives a pointer or 0, and the test of that
    pointer counts 85 percent; `field_184` and `isDead()` in one condition count 29 percent, because `isActor()` is called behind them;
    the nested test of the last vehicle lets 57.5 percent pass; the tests for 7 and 6 let 72 percent pass each.
    9,100 * 0.85 * 0.29 * 0.575 * 0.72 * 0.72 = 668 gives 136 (`groups`), 136 (`doorCount`) and 134 (`begin`), and the build had just that.
    It had 6 words left.
  - Those 6 words were the address of the group in the two blocks that load `begin` and `end` for the merge: r1 in retail, r2 here. With
    `range` GCC's tree pass moves only the address of the group into these blocks, which is then one value with the address of the first
    test, and a later pass moves the two loads. It needs the array form in both tests of the character's own group. That suggests that the
    two pointers are not plain members of `Group` in the original.
  - Not better: the test for 6 as a bool or through a helper (folded before the estimates); `&&` or early returns in the police test (moved
    blocks, or `begin` first); one reference to the group for both tests (856 bytes); begin and end through a struct of their own (864
    to 912 bytes); `range[1] == range[0]` (2 and 4 words).
  - Not tried on this form: other operand orders or types in the compare, `begin` and `end` as an array member of `Group`, and the file
    without each of the forms above.

```cpp
// GameObjectManager::isCop() in another form: begin and end are read as an array of two pointers. Name inferred.
static inline bool isCopKind(int metatype)
{
    const GameObjectManager::Group &group = GameObjectManager::sGom.groups[metatype];
    int *const *const range = &group.begin;
    const int value = range[0] == range[1] ? -1 : *range[0];
    return value >= 0;
}

Vehicle *Character::getClosestVehicleFrom(bool unoccupied) const
{
    const Vector3 position = GetPosition();
    Vehicle *closest = 0;
    float closestDistance;
    for (LevelObject *object = manager->GetFirst(0); object; object = object->next) {
        Vehicle *candidate = 0;
        if (object->isVehicle() && !object->isDead())
            candidate = static_cast<Vehicle *>(object);
        if (!candidate)
            continue;
        if (!candidate->field_184 || candidate->isDead())
            continue;
        if (candidate->isActor()) {
            if (candidate != getLastVehicle(this))
                continue;
        }
        if (candidate->info->type == 7)
            continue;
        if (candidate->info->type == 6)
            continue;
        const bool occupied = (candidate->doorCount > 0 && candidate->doors[0].user)
            || (candidate->taggedBy && isCopKind(candidate->taggedBy->metatype));
        if (occupied) {
            if (isCopKind(metatype))
                continue;
            if (unoccupied)
                continue;
            if (candidate->getDriver() == Player::s_player)
                continue;
        }
        if (isCopKind(metatype) && !isCopKind(candidate->metatype))
            continue;
        const float distance = candidate->GetPosition().getDistanceFromSQ(position);
        if (!closest || distance < closestDistance) {
            closest = candidate;
            closestDistance = distance;
        }
    }
    // The rest is as in Character.cpp.
```

- Round 37 (w15), 2 attempts (9 and 47 forms): matched.
  - The order of the last compare comes from the tree pass PRE. `begin` is a new PHI node behind the merge there, `end` a plain load, and
    the lower SSA number goes first. PRE takes its numbers from released names: the PHI got 136, and `end` had 151. RTL keeps the order.
  - `isNearer()` with an early return together with `isHit()` releases the names in an order that gives the PHI a higher number. Each of
    the two alone leaves the one word.
  - A real array member in `Group`, read through a pointer to its first element, gives the same code without the array reading of two
    members. It needs a change of `CharacterInternal.h`. Read directly as `group.members[0]` it has 6 words, as does a structure.
  - Without a form, in different words: plain `begin` and `end` 7; `&&` in the police test or the one of the class 59; no test of the
    candidate 888 bytes; one condition for the last vehicle 83; one for 7 and 6 876 bytes; one for the occupied vehicle 41 or 59;
    `getLastVehicle()`, `isNearer()` or `isHit()` written out 1 each; -O2 2. `-fsigned-char` is not needed.
