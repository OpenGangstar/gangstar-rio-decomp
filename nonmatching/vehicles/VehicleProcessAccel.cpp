// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::_processAccel has retail's size but differs in 7 of 170 words. At +0x94 retail copies the low ratio before it
// adds the index of the high one, and the four instructions of b2Body::SetAwake stand in another order.
//
// Cause, from the dumps: both places are short branches that GCC turns into conditional instructions. Here the third
// if-conversion pass does that before the second scheduling pass (-fdump-rtl-ce3, both on pass 2, after the block in
// front of them was merged). Retail's order is the order of the unconverted blocks: with -fno-if-conversion2 the end of
// the function has exactly retail's four instructions. So retail scheduled plain branches there and the ARM back end
// made them conditional while printing, although it did convert the selection of the two gear indices before.
// The other word is the address register, r8 in retail and r0 here, which reload chooses.
//
// Three attempts: an assignment before the test, an if/else for the high ratio and the opposite order of the two stores
// of SetAwake change nothing or give 684 bytes. -O2 gives the same 7 words, -fno-if-conversion2 gives 704 bytes.
// Round 10, one attempt: helpers for the first gear, the two gears, the force, SetAwake and the cooling, alone and in
// pairs, used or not (30 variants), give 7 or 15 words or 692 bytes. Next:
// a source form in which both blocks hold an instruction that has no conditional form when that pass runs.
//
// Round 14, dumps only, no new form (still 7 words): the last if-conversion pass turns two short branches into conditional
// instructions here. Retail kept the branches.

// Round 15, two attempts (about 40 forms), none adopted. Other forms of the gear selection, the high ratio, the cooling and the
// call of SetAwake keep the 7 words or are worse. The same forms with -fno-if-conversion2 give 676 to 724 bytes, because the gear
// selection then keeps its branches, which retail did convert.
//
// Round 16: in a merged file of the whole unit (0x617bb8 to 0x62e46c, -fno-unit-at-a-time, -finline-limit=300) the function
// has the same 7 words. The calls that are expanded agree with retail, so the neighbours are not the cause.
//
// Round 17, two attempts, none adopted. 49 compiler flags, one at a time as a diagnosis, give the same 7 words or more. Named
// pointers and references for the ratios and the body, and the high ratio as an assignment behind the low one, keep the 7 words
// or give 15.
//
// Round 19, dumps only, no new form (still 7 words). Here the last if-conversion pass works in two rounds. The first converts the
// selection of the two gears and the lower limit of unknown_554; only the second converts the high ratio and SetAwake, whose
// blocks were merged with the ones in front of them before. In retail the selection of the gears is converted and the two
// others are not. Every other copy of SetAwake in retail has our order. Vehicle::_updateNPCEngine has the same trait.
// Exchanged operands are therefore not the cause.
//
// Round 20, one attempt (18 variants), not adopted: branch hints, as a diagnosis, on the high ratio, the lower limit and SetAwake.
// They keep the 7 words or give 19, so the estimate of these branches is not the cause. The pass counts the instructions
// of a block, so retail's blocks may have held more, such as copies that a later pass removed. This is not proved.
//
// Round 20, second worker, six attempts (about 150 forms and flags), none adopted. A way in which the last if-conversion pass
// leaves SetAwake alone: the test "!first && gear == gearCount" makes GCC put a copy of the block that computes the high ratio
// in front of the epilogue. The block of SetAwake then ends with a jump over that copy and is not converted, its four
// instructions get retail's order, and block reordering moves the copy away afterwards. That form is 32 bytes too short in
// the gear selection. So retail probably had a block between SetAwake and the epilogue at that point; if it was the high ratio,
// both differences have one cause. The address register becomes r8 when the test is "gearCount <= 1" with the branches
// exchanged, or when a loop that GCC unrolls completely lowers the estimates; the other words then get worse (15 and 18 words).
//
// Round 24, six attempts (20, 40, 40, 48, 48 and 48 forms), none below 7 words: a switch with one case for the high ratio, SetAwake,
// the gear selection and the limits, exchanged arms, late helpers for the gears and the high ratio, and early returns before
// SetAwake. "!first && gear == gearCount" gives 632 to 728 bytes with every form of the selection that was tried. From the dump: the last
// if-conversion pass converts one branch per block in its first round and the rest in the second. Both blocks
// must be separated from their joins by another block to stay unconverted, and no form here does that.
//
// Round 29 (w07), two attempts (35 and 6 forms), none below 7 words. First: five forms of the gear selection (two with a switch over the
// gear, one that replaces gear -1 by 1) with six forms of the high ratio, and WakeUp() in place of SetAwake() (20 bytes too short).
// Second: the cooling and SetAwake written out in both arms or behind each other's test, the end of the calculation in both arms (704 to
// 744 bytes, GCC does not merge them again), the two outer arms exchanged (12 words), and a reference to the body (7 words).
//
// Round 22 of w12, five attempts (50, 48, 50, 49 and 45 forms), none below 7 words. Of the 7 words three belong to the high ratio (one
// register, and its order) and four to the order in SetAwake.
// - Both places get retail's order if jump threading leaves a copy of a block at the end of the function, in front of the epilogue,
//   while the last if-conversion pass runs. With "lower > 0 && gear == gearCount" for the low ratio and "lower == 0" in the test of the
//   progress, both orders are retail's in 680 bytes, but the gear selection keeps its branches and a second copy of the high ratio
//   stays (162 words by position).
// - "gear == gearCount && !first" keeps the gear selection and corrects SetAwake, because the copy of the low ratio then stands at the
//   end. But the test of first stays in the code (708 bytes). Retail has no such test, so it would have to disappear after the threading.
// - Searched: ten forms of the high ratio with five of the selection; the count compared first or last with about 25 redundant second
//   tests, and with up to five tests in front of the progress; the same with an unsigned compare; and the parts of the function as
//   helpers, expanded early or late, alone and in pairs (7 words or more).
// - Redundant tests that GCC can remove disappear before the threading (7 words again); the others stay (692 bytes or more).
//
// Round 34 (w03), three attempts (21, 35 and 50 compilations), none below 7 words. All seven words are order, or follow from it: none is an
// operand or a pair of values that the allocator could exchange.
// - The last if-conversion pass converts at most 5 instructions, or 10 with an else block. The selection has 5 with else, the lower limit
//   of unknown_554 3, the high ratio and SetAwake 4 each. Retail's result is what a limit of 3 would give, but the limit follows from the
//   branch cost of the processor: 13 accepted -mtune and -mcpu values keep the 7 words or are worse, like the attributes cold, hot and O2.
// - Five forms of the selection with the high ratio computed first, by a selected index, or as an assignment over the low one: 7 words
//   or more.
// - In one file with VehicleUpdate.cpp, its caller, and with 24 other Vehicle files, before or behind them: 7 words, or more with
//   VehicleCloseDoor.cpp and VehicleGrabSceneNode.cpp. The neighbours have no influence on the address register either.
//
// Round 36 (w01), dumps only, no new form and no attempt (still 7 words). The question was whether a block that is longer during the last
// if-conversion pass explains retail, or a limit of 3 instructions as supposed in round 34.
// - A limit does not explain it. The selection (5 instructions, converted in retail) and the high ratio (4, not converted) both have an
//   else block and so the same limit. Any limit that lets the selection through also lets the high ratio through.
// - Length is improbable. With the limits of round 34 the high ratio would need 7 more instructions during the pass and SetAwake 2 more, and
//   all of them would have to disappear before the second scheduling pass.
// - The pass converts the selection and the lower limit of unknown_554 in its first round, the high ratio and SetAwake in the second, and
//   finds nothing more in the third. So what remains is the position of the blocks, as in rounds 20, 22 and 24: another block between each
//   of the two and its join while the pass runs. No natural source form with that effect is known.
#include "../../src/game/vehicles/Vehicle.h"

void Vehicle::_processAccel(int time)
{
    if (driveDirection == 3) {
        engineForce = GetBraking() * acceleratorAmount;
    } else {
        float low;
        float high;
        float progress;
        if (gearProfiles[gearProfile].gearCount > 1) {
            const bool first = gear == -1 || gear == 1;
            const int lower = first ? 0 : gear - 1;
            const int upper = first ? 1 : gear;
            low = accelerationForce * gearProfiles[gearProfile].gearRatios[lower];
            high = gear == static_cast<int>(gearProfiles[gearProfile].gearCount) ? low : accelerationForce * gearProfiles[gearProfile].gearRatios[upper];
            if (first)
                progress = speed / 1000.0f * 3600.0f / npcMaxSpeed / gearProfiles[gearProfile].shiftSpeeds[0];
            else
                progress = (speed / 1000.0f * 3600.0f / npcMaxSpeed - gearProfiles[gearProfile].shiftSpeeds[gear - 2])
                    / (gearProfiles[gearProfile].shiftSpeeds[gear - 1] - gearProfiles[gearProfile].shiftSpeeds[gear - 2]);
        } else {
            low = 0.0f;
            high = accelerationForce * gearProfiles[gearProfile].gearRatios[gear - 1];
            const float remaining = (1.0f - speed / maxSpeed) * 1.5f;
            const float slowdown = clamp(gearProfiles[gearProfile].slowdown, 0.0f, 1.0f);
            progress = (1.0f - slowdown) + remaining * slowdown;
        }
        progress = clamp(progress, 0.0f, 1.0f);
        engineForce = (low + (high - low) * progress) * acceleratorAmount;
    }
    unknown_554 += time / -100.0f;
    if (unknown_554 < 0.0f)
        unknown_554 = 0.0f;
    body->SetAwake(true);
}
