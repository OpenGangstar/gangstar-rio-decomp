// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching yet; state since round 47 (w03): 7,900 of 7,900 bytes; 40 of 1,975 words differ, all of them stack slots or the order that follows from
// them. The code is now nearer to the PowerVR SDK than the form with 36 words, which is kept in build/workers/w03/r47/old_draft.cpp.
// The notes of the rounds up to 46 below describe that older form, also where they say "here" or "this source".
//
// Round 47 (w03), six attempts. What changed in the code:
// - The colour blend is one statement: (A * 8 + weight * (B - A)) >> 3. With ">>= 3" in a statement of its own, scalar replacement needs
//   other names and PRE finds four too many.
// - InterpolateColours has the SDK's order (both positions, then the offsets), the coordinate limit is turned (round 46), nextRow is int
//   and the early return on both sizes is gone. PRE now has 27 names, and all nine slots of the group of sum 29 and the pair
//   +360/+364 are right.
// - "if (!YSize) return 0;" is a stand-in for an unknown cause (see round 46). VRP removes it.
// What is open, 40 words: +108/+112/+116 change places, and so do +136/+140 and +20/+24.
// - +108 belongs to nextRow. Slots go by the summed frequency: nextRow has 92 and comes behind two values of 108 each; in retail it comes
//   before them, so its sum is 108 to 117. Its sum is 28 + 2 * (block behind the loop) + 2 * (block in front of the loop), in
//   thousandths. The test gives 16 for both (0.61 of the call's frequency). Retail needs 40 to 44 together: both at about 0.72 to 0.8, or
//   the full 27 in front of the loop and 13 to 17 behind it. So the cause is not an early return with 0.61 on both sides.
// - "<= 1" or "== 1" on one size gives 0.81 on both sides. tracesim.py is exact there and the order of the blocks is right, but the
//   registers in front of the loops are not (1,876 instructions). An early return combines its 39 percent with the 27 of the comparison,
//   also if the result is calculated or the body is nested, so 0.73 was not reached (14 forms).
// - Tests behind the loop on shift, sourceBit, smallerSize or YSize (12): 27 or 51 names, and the three assertions are out of line.
// - Loop forms (9: trailing continue, for, break, goto, do-while, return inside): always 27 names without the test (with ">>= 3"), and the
//   frequency behind the loop stays that of the call. Trailing continue gives worse code.
// - Order of the head of InterpolateColours (14): only the SDK's order has retail's instructions.
// - The definition of util_number_is_power_2() in front (retail has it directly behind this function, so it belongs to the same file) or
//   its type bool: no effect. Retail holds no text of a further assertion of this file.
//
// Up to round 46: 7,900 of 7,900 bytes; 36 of 1,975 words differ. Every instruction of retail is here with its operation, order
// and registers; only the offsets of stack slots differ.
// The assertion on ModulationBits emits no code, because GCC proves it, but retail still holds its text
// and the signature of UnpackModulations. It is what brings the frame and the hoisted strings in line.
// The line number of the ModulationBits assertion is unknown; 300 is a placeholder without effect.
//
// Remaining difference: nine stack slots from +288 to +328, and the pairs +140/+144 and +360/+364. They hold spilled pseudo
// registers, not variables (IRA dump): all of this group have the summed frequency 29, and ties go by register number, so the
// value with the highest SSA version gets the lowest offset. PRE gives these versions when it hoists the values. It takes them
// from the list of freed names, the last freed one first. Retail's slots need descending versions in this order: width - 1,
// columns - 1, then the colour addresses +32, +64, +16, +96, +80, +112, and last +48. PRE inserts them as width - 1,
// columns - 1, +0, +32, +64, +96, +16, +48, +80, +112, so all need freed names, at least 23. Here 19 are free.
// The list is predictable: the names that disappear between the dumps of fre and copyprop2, in the order of the blocks and within a
// block from the last statement to the first; PRE starts at the end of that list. Each copy of TwiddleUV gives five: the two
// tests of the early return, their "||" and two copies of "remaining".
//
// Round 28, six attempts, judged by the order of these versions (pairs of 36 in the wrong order; 25 here):
// - The early return of TwiddleUV as separate tests, before, inside and after the selection (39): 0 or 7 free names, 32.
// - unpackColours with the packed word or the colour in a local, a pixel loop, an unsigned counter and blockColumn() split in
//   getModulation (50): these three forms together give 24 free names and 8 pairs, but 48 words.
// - UnpackModulations with other selections, unsigned positions and an unsigned mode (49): an unsigned mode frees 32 names more and
//   gives 7 pairs, but the code has one more load (7,904 bytes) and bhi for two bcc. A conditional value gives 3 or 4 pairs.
// - The unsigned mode with the forms above (48): 2 pairs at best.
// - The same with the packed word in a local (48): 1 pair; only +32 and +64 are exchanged, still 7,904 bytes.
// - int, U32 and bool for the mode with int and U32 for the elements of both arrays (40): 1 pair, 7,876 to 7,920 bytes.
// So about 41 free names, nearly all from the unrolled loops of UnpackModulations, fit retail's order best. What is missing is
// a form of that function that frees them without the additional load.
//
// Round 29 (read in Ghidra in round 28). The additional load is not a second read of memory: it is y, a spilled register, loaded twice
// for the row, because y - 2 and height - 1 change places in the "&" of the row limit. The order of SSA versions causes this too.
// Needs on retail's list, L0 being the first name that PRE takes (indexes as in this source: L1 is y - 2, L2 width - 1, L3 height - 1,
// L6 columns - 1, L15, L16, L17 the addresses +32, +64, +96, L18 +16, L19 +48, L20 +80, L21 +112):
//   L2 > L6 > L15 > L16 > L18 > L17 > L20 > L21 > L19. This source also has L3 < L1, L8 < L7 and L10 < L11 (operand order).
// The slots from +284 down already agree here with ascending fresh names, so retail's list is probably only 22 to about 34 long; the
// 41 names of round 28 were then too many, and their single wrong pair was chance.
// This source's own list meets L2 to L18 exactly if it starts 17 names earlier; then only L19 to L21 are wrong, which are the
// copies left by TwiddleUV (728, 72, 469). So the search should go on there, not in UnpackModulations.
// Four attempts (words differ / pairs in the wrong order):
// - Types and order of the block positions on the form with 41 names (48): an unsigned column gives 7,900 bytes, 66 words at best.
// - Block indices in variables of their own, same form (48): always 7,904 or 7,908 bytes, 1 pair at best.
// - TwiddleUV on this source: selection as "if", start value or conditional, result by early return, nested or in a variable, the test
//   in a bool, the result in a variable before the address (48): the list stays the same, 36 words at best.
// - The early return with one comparison, also with an unsigned mode (36): 7 or 39 names, 7,908 and 7,912 bytes.
//
// Round 27, six attempts on the number of free names (words that differ / free names; 61 / 5 before):
// - 31 forms one by one. Only dead branches add names: u from blockColumn(x, 1) or blockColumn(x, 0), 61 / 13. A conditional
//   expression for the single modulation bits frees 107 and nearly gives retail's order, but other code (7,904 bytes).
// - Combinations (31): loop variables at the start of UnpackModulations, 52 / 5; with blockColumn() split in getModulation as well and
//   a loop for the pixels, 44 / 16, but with the wrong operands in the loop test.
// - Other locals at the start of their functions (48): no effect.
// - The coordinate limit as a macro (45): nine more names, 55 / 14. As a function it adds none.
// - That macro in a statement of its own, before the division (48): 36 / 13. This puts all code before the loops into retail's order.
// - Types and variables of the block positions (48): the form below, 36 / 19. The best with more names is 36 / 24 (unsigned column and
//   row, signed next ones): all addresses get freed names there, but not in retail's order.
//
// The early return of TwiddleUV is inferred. Both sizes are at least 2, so VRP removes the test, but it lowers the frequency
// of the block after the loop. That keeps the YPos assertion blocks of the last three calls in line and puts all assertion
// blocks into retail's order. The test has to read YSize and XSize: with smallerSize the operands of the loop test are
// exchanged, because smallerSize then gets a lower SSA version than sourceBit. This form needs no helper and no hint.
//
// Round 26, operands of the loop test, five attempts: seven tests for the early return, each without a helper, with an inline
// one and with a "used" one (21 builds; || of both sizes after the selection is the best); its spelling, place and
// value (42; the same code after the selection, 7,904 bytes before the assertions); a file-local switch that is never
// set (48; 7,888 to 7,904 bytes); the sibling project's decoder with the assertions and the early return (18; 7,892 to
// 7,920 bytes, or 7,900 with 1,273 words); 16 shapes of the test on the present form (48; none better).
// Stack slots, five attempts: KEEP_INSIDE() as a function, which corrects the code before the loops, a conditional
// expression for blockWidth, a maximum helper, a pixel pointer (32); forms of blockColumn(), declaration order, place of the
// locals (48); selection, last expression and declarations in TwiddleUV (36); signedness of the block positions and the shift
// (48; an unsigned column removes the differences in UnpackModulations); small inline helpers (48; none better).
// Without KEEP_INSIDE() and with an unsigned shift 57 words differ, but then also the order of the code before the loops.
//
// Round 25 had 36 differing words with the rest of TwiddleUV in an inferred helper marked "used" and a test of smallerSize. That
// form is given up: it needs the hint, and the loop test has the wrong operand order in all four copies.
// Tried there as well: a bool helper for each assertion test, other ways out of the loop, forms of the early return on
// smallerSize, loop and increment forms, results of the helper, the order of the terms in the colour blend, copy order, signed
// rows, the memcmp test and a bool for transparent.
// Earlier rounds: loop forms, the size selection, argument types, linkage of TwiddleUV, the decoder of the PowerVR SDK as the
// sibling project gangstar-wch has it, BlkXp1, BlkYp1 and ShiftCount unsigned, types of the locals, order of the definitions,
// named bools, do-while in TwiddleUV and a bool for twoBitMode.
// With -fPIC the call of util_number_is_power_2() stays a call even if the function is defined in this file.
//
// Decoder for PowerVR textures with 2 or 4 bits per pixel. Every block of 8 bytes stores two
// low-precision colours and the modulation bits of its pixels. A pixel blends the colours of the
// four nearest blocks. The retail assertion texts name TwiddleUV, InterpolateColours, their
// parameters and the original file; the other names are descriptive.
// Round 30 (nine single variants, no search): the aim was 36 free names instead of 19, with the same order at the bottom of the
// list. No variant puts the rows +16, +32, +64 and +96 right. Names / bytes:
// - InterpolateColours: Result[k] as the running value, 43 / 7,868. Result[k] stored twice, 35 / 7,868, and with the pixel loop
//   36 / 7,868: the right length, but 32 bytes of code are missing, so the two reads of Result[k] are not in retail. An inline
//   function for the two horizontal blends, 3 / 7,904.
// - decompress: the colour sum in two statements (result[i] = ..., result[i] += ...), 23 / 7,896. blockRow() written out, the same code.
// - PVRTCDecompress: the pixel offset written out in each of the four stores, 31 / 7,900, 83 words: some comparisons turn round.
//   With blockColumn() split and an unsigned k, 35 / 7,892; as a pixel loop with both, 0 / 7,940.
// The names of these changes do not add up, so a length cannot be predicted from the single counts. TwiddleUV was not changed.
// Round 34 (w16), seven searches, none better; the code is unchanged. All 36 words are offsets of stack slots.
// - The head of InterpolateColours decides how many freed names are left: as here 19; with u set by an "if" of its own behind v and the
//   two subtractions later 57 (by the prediction), 7,904 bytes, and only two of the 36 pairs wrong: +32/+64 and +80/+112. Three such
//   forms give the same.
// - With that head and the coordinate limit as "size - 1 < position ? size - 1 : position" the length is right again: 7,900 bytes, 161
//   words, 38 of them more than a slot. The same two pairs are wrong, and the unsigned rows and columns are exchanged.
// - The names at the end of the list do not depend on that head. So for each form all lengths of the list can be tried without a build.
//   For the present UnpackModulations and TwiddleUV no length fits; at least three relations stay wrong, also with seven other forms of
//   TwiddleUV.
// - The pair +80/+112 comes from the reads of packed[i] in the opaque branch of unpackColours(). It is right if the blue is read first or
//   packed[i] is kept in a local, at 47 or 41 names. Then +32/+64, which comes from the smallest loop of UnpackModulations, and one
//   operand order are left.
// - The local with the new head gives 43 names instead of the needed 41, 7,904 bytes.
// - An unsigned mode leaves one wrong pair (+16/+96), but only at 241 to 257 names; 75 to 89 are there.
// - No effect: an array for the two words of the block, const parameters, all locals at the top of the function, the sum of TwiddleUV in
//   a statement.
// Round 35 (w16), three attempts (76 builds), none better; the code is unchanged. Base: the head of InterpolateColours from round 34.
// - Its surplus instruction (7,904 bytes) is a second load of y near +0xa8, because the names of "y - 2" and "height - 1" change places.
//   The coordinate limit as "size - 1 < position ? size - 1 : position" removes it: 7,900 bytes, 161 words, 38 of them more than a slot.
//   Then four relations are wrong: +32/+64, +80/+112, row + 1 against rows - 1, and the unsigned columns against the unsigned rows.
// - UnpackModulations and TwiddleUV, written differently with the same code: a local for the value or the address of an element, plain
//   instead of compound assignments, declarations first, the early return behind the locals, negated, as "== 1", nested or with "< 2".
//   None improves the list of released names. A local for the row changes the list, but also the code (7,732 to 7,900 bytes).
// - Two separate early returns, or none, give a list with a length at which only row + 1 against rows - 1 is wrong (28 names; 46 and 26
//   are there), but the code is then 7,908 or 7,920 bytes.
// - unpackColours() with that base and the limit: 14 forms. Alpha before the widened blue gives 143 words. Each widening of the other
//   branch right behind its own value gives 82 words, 17 of them more than a slot. The list of names is no better.
// Round 42 (w09), six attempts; no match, the code is unchanged. Helpers: build/workers/w09/r42.
// - The 36 words are three groups of spilled values with equal sums: 18 words for the nine values of sum 29 (+288 to +328), 12 for the
//   addresses of the rows 1 and 2 in UnpackModulations (+136, +140, +144; sum 79) and 6 for the rows y - 1 and y + 1 of getModulation
//   (+360, +364; sum 4). This code has no second load of y; that belongs only to the head of InterpolateColours from round 34. The sum of
//   y is 13 with both heads and y is in memory with both, so it does not compete for a register.
// - Each level of inline expansion reverses the order of the local variables, and this order decides the groups of 12 and 6. Without the
//   function decompress(), its body written in PVRTCDecompress with "int tile = 1", the group of 6 is right, and so are +140 and +328.
//   But the released names shift: 7,900 bytes, 56 words, with two comparisons turned round and some instructions in front of the loops in
//   another order. This suggests, but does not prove, that retail has one level less or expands these two helpers late.
// - The list of names was calculated for every length, and the calculation agreed with the builds name by name. With packed[i] in a local
//   only +32/+64 is wrong if 41 names are left; that build leaves 6 (61 words). With y - 2 below height - 1, as 41 names would give it,
//   the form without decompress() has retail's code for the row.
// - +32/+64 would need a block of the first loop of UnpackModulations that releases only one name. Pointers to the rows do that, but the
//   code is then 7,604 or 7,680 bytes of instructions, retail has 7,492. The row, the column or both as integer locals, in one, two or
//   three loops (16): 7,324, 7,496 or 7,744 bytes.
// - The head of round 34 on the form without decompress(), with that local: 44 names, 7,496 bytes of instructions. 45 heads (order of u,
//   v and width, three forms each of u and width): 0, 36, 40 or 44 names, never 41, and 7,476, 7,496, 7,532 or 7,536 bytes of
//   instructions.
// - The turned limit of round 34, 161 words: 93 slots, 15 registers, 53 other instructions or another order (34 in front of the loops, 19
//   in TwiddleUV). They are not the registers of one loop, so it is no better base. Without decompress() the turned limit has no effect,
//   because tile is then known early.
// Round 43 (w09), one attempt, otherwise calculated; no match, the code is unchanged.
// - One inline level less changes the order of the locals but hardly the number of released names: 482 in the list instead of 481, 20
//   left for PRE instead of 19, and the first 37 places have the same order. So it cannot be joined with the local for packed[i] to a
//   match: at 41 names +32/+64 stays wrong in both.
// - getModulation() merged with decompress(), to turn only the group of 6 (calculated: 30 words): 7,444 bytes of instructions, 1,841
//   words. weight and transparent then have no address taken and become registers too early. So retail has this function, with pointers
//   for both results.
// - Unsigned sizes and block positions, which leave out some of the four casts in front of TwiddleUV, were calculated on eight of the
//   lists for each set of casts and up to 420 names: no list has all relations right, the best have one wrong (+32/+64 or +16/+96).
// - What is missing: with the local for packed[i], 35 more released names behind UnpackModulations (6 are left, 41 are needed), and in
//   the first loop of UnpackModulations place 25 of the list above place 24 (now 1662 and 1664: the scaled row and the column of the same
//   statement).
// Round 44 (w09), only calculated from the dumps of round 42, nothing built; the code is unchanged. Can code that GCC removes supply the
// 35 names?
// - Checks with an empty body: expected 0 (not built), because they should vanish when the helper is cleaned up, before it is expanded.
//   Each further call of TwiddleUV releases 5 names.
// - Weight tables filled by loops: against retail, which reads them from constant data.
// - Copying the colours by element: already here, InterpolateColours releases 48 and 43 names in its two calls.
// - Work per colour channel: by the builds of round 30, 12 for the pixel offset in each store and 4 for the colour sum in two statements.
//   No sum of these gives 35. Besides, such counts did not add up in round 30.
// - A constant mode, blockColumn(x, 1) and blockColumn(x, 0): 8 for both calls (round 27), already here.
// - The second number cannot come from any of them, nor from the order of row and column in the source. cunrolli makes the first pixel of
//   the first loop in UnpackModulations only after about 797 other names, and only 15 released names exist then. So its copies get new
//   names in the order of the statements, and in the list the later statement of a block always stands first with the higher number.
//   Place 25 above place 24 needs a block boundary between the two, or other statements there. In later copies, which keep old names, the
//   numbers can also rise.
// Round 46 (w03), six attempts; no match, the code is unchanged, but there is a better base for the next round. Helpers and sources:
// build/workers/w03/r46 (u4.cpp is the form described below).
// - The text of the PowerVR SDK as gangstar-wch has it, with the seven assertions, without any early return in TwiddleUV, and with the
//   coordinate limit as "size - 1 < position ? size - 1 : position", leaves 27 released names for PRE. That is a length at which all
//   nine values of the group of sum 29 get retail's order. So the order of the slots supports the SDK's own text, and the early return
//   below ("YSize <= 1 || XSize <= 1") is probably not in retail; it releases other names. The code of that form is 7,512 bytes of
//   instructions (retail 7,492), because the YPos assertions of the last three calls go out of line.
// - These three blocks stay in line if the block behind the loop is less frequent than the block of the call. Basic block reordering
//   keeps a block in line if twice its frequency reaches that of the edge around it, so the limit is about 0.82 of the call's frequency.
//   In the early return forms here it is 0.61. This needs a path around the end of TwiddleUV that the compiler removes later.
// - The same text with "if (!YSize) return 0;" between the assertions and the selection (u4.cpp) has 7,492 bytes of instructions and
//   differs in 60 words: nearly all are stack slots, the rest is the order of a few instructions and one operand in front of the
//   loops. It leaves 31 names. The four that are too many are the PHIs of the return value, one for each call; dce1 releases them.
//   With 27 the calculated order is right. XSize in the test, another return value, a nested block or the sum in the return statement
//   give the same 31 names. The test is only a stand-in for the real cause, which is still unknown.
// - Other tests (36 forms with the one above, three attempts): "<= 1", "== 1" or "< 2" on one size, 31 names, 1,876 instructions instead
//   of 1,873; both sizes with "||", 43 or 47 names; on smallerSize, 47; in front of or between the assertions, 55; "&", "|" or the
//   product of the sizes, other code.
// - Unsigned block positions and sizes on that form (12): 20 to 30 names, always more differences. They are int.
// - A test around the loop, around loop and shift, or around both and the sum, with while and do-while (13): 47 to 55 names.
// - Frequencies: entry block 3, block of a pixel 278 of 10,000. The values of one group stand in blocks of equal frequency, so no own
//   array for a scope was tried. Miami Vindication has only an unmatched draft of the same text.
// - What is missing: a cause for the less frequent block that releases no name after copyprop2, or four names fewer elsewhere.

typedef unsigned long U32;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" int memcmp(const void *left, const void *right, unsigned int count);
extern "C" void *memcpy(void *destination, const void *source, unsigned int count);

bool util_number_is_power_2(unsigned int number);

#define POWER_OF_2(number) util_number_is_power_2(number)
#define PVRT_ASSERT(line, condition)                                                              \
    ((condition) ? (void)0                                                                        \
                 : __assert2("e:\\HRP\\GangstarRio\\lib\\glitch\\projects/../source/PVRT/PVRTDecompress.cpp", \
                             line, __PRETTY_FUNCTION__, #condition))

enum {
    BlockHeight = 4,
    BlockWidth2Bpp = 8,
    BlockWidth4Bpp = 4,
    PunchThrough = 2
};

struct AMTC_BLOCK_STRUCT {
    U32 modulation;
    U32 colours; // bit 0 selects the modulation mode
};

struct BlockColours {
    int channels[2][4]; // colours A and B: red, green, blue with 5 bits and alpha with 4
};

// Reads the two colours of a block. Bit 15 marks an opaque colour.
static void unpackColours(const AMTC_BLOCK_STRUCT *block, int colours[2][4])
{
    U32 packed[2];
    packed[0] = block->colours & 0xfffe;
    packed[1] = block->colours >> 16;

    for (int i = 0; i < 2; i++) {
        if (packed[i] & 0x8000) {
            colours[i][0] = (packed[i] >> 10) & 0x1f;
            colours[i][1] = (packed[i] >> 5) & 0x1f;
            colours[i][2] = packed[i] & 0x1f;
            if (i == 0)
                colours[0][2] |= colours[0][2] >> 4;
            colours[i][3] = 0xf;
        } else {
            colours[i][0] = (packed[i] >> 7) & 0x1e;
            colours[i][1] = (packed[i] >> 3) & 0x1e;
            colours[i][0] |= colours[i][0] >> 4;
            colours[i][1] |= colours[i][1] >> 4;
            colours[i][2] = (packed[i] & 0xf) << 1;
            // Retail widens the blue of colour A in both cases, also for colour B.
            if (i == 0)
                colours[0][2] |= colours[0][2] >> 3;
            else
                colours[0][2] |= colours[0][2] >> 4;
            colours[i][3] = (packed[i] >> 11) & 0xe;
        }
    }
}

// Expands the modulation bits of one block into its part of the 2x2 block neighbourhood.
static void UnpackModulations(const AMTC_BLOCK_STRUCT *block, int twoBitMode, int values[8][16], int modes[8][16],
                             int startX, int startY)
{
    int x, y;
    int mode = block->colours & 1;
    U32 ModulationBits = block->modulation;

    if (twoBitMode && mode) {
        // Only every second pixel is stored; the others are interpolated later.
        for (y = 0; y < BlockHeight; y++) {
            for (x = 0; x < BlockWidth2Bpp; x++) {
                modes[y + startY][x + startX] = mode;
                if (((x ^ y) & 1) == 0) {
                    values[y + startY][x + startX] = ModulationBits & 3;
                    ModulationBits >>= 2;
                }
            }
        }
    } else if (twoBitMode) {
        for (y = 0; y < BlockHeight; y++) {
            for (x = 0; x < BlockWidth2Bpp; x++) {
                modes[y + startY][x + startX] = mode;
                if (ModulationBits & 1)
                    values[y + startY][x + startX] = 3;
                else
                    values[y + startY][x + startX] = 0;
                ModulationBits >>= 1;
            }
        }
    } else {
        for (y = 0; y < BlockHeight; y++) {
            for (x = 0; x < BlockWidth4Bpp; x++) {
                modes[y + startY][x + startX] = mode;
                values[y + startY][x + startX] = ModulationBits & 3;
                ModulationBits >>= 2;
            }
        }
    }

    PVRT_ASSERT(300, ModulationBits==0);
}

// Position of a pixel relative to the centre of the top left block, plus half a block.
static inline int blockColumn(int x, int twoBitMode)
{
    if (twoBitMode)
        return (x & 7) | ((~x & 4) << 1);
    return (x & 3) | ((~x & 2) << 1);
}

static inline int blockRow(int y)
{
    return (y & 3) | ((~y & 2) << 1);
}

// Bilinear blend of one colour of four neighbouring blocks, widened to 8 bits per channel.
static void InterpolateColours(const int *P, const int *Q, const int *R, const int *S, int twoBitMode,
                               int x, int y, int *Result)
{
    int topLeft[4], topRight[4], bottomLeft[4], bottomRight[4];
    int k;

    for (k = 0; k < 4; k++) {
        topLeft[k] = P[k];
        topRight[k] = Q[k];
        bottomLeft[k] = R[k];
        bottomRight[k] = S[k];
    }

    int v = blockRow(y);
    int u = blockColumn(x, twoBitMode);
    int width;
    v -= BlockHeight / 2;
    if (twoBitMode) {
        u -= BlockWidth2Bpp / 2;
        width = 8;
    } else {
        u -= BlockWidth4Bpp / 2;
        width = 4;
    }

    for (k = 0; k < 4; k++) {
        int top = topLeft[k] * width + u * (topRight[k] - topLeft[k]);
        int bottom = bottomLeft[k] * width + u * (bottomRight[k] - bottomLeft[k]);
        top = top * 4 + v * (bottom - top);
        Result[k] = top;
    }

    if (twoBitMode) {
        for (k = 0; k < 3; k++)
            Result[k] >>= 2;
        Result[3] >>= 1;
    } else {
        for (k = 0; k < 3; k++)
            Result[k] >>= 1;
    }

    for (k = 0; k < 4; k++)
        PVRT_ASSERT(423, Result[k] < 256);

    for (k = 0; k < 3; k++)
        Result[k] += Result[k] >> 5;
    Result[3] += Result[3] >> 4;

    for (k = 0; k < 4; k++)
        PVRT_ASSERT(443, Result[k] < 256);
}

// Finds the blend weight of a pixel, 0 to 8, and whether the pixel is fully transparent.
static void getModulation(int x, int y, int twoBitMode, const int values[8][16], const int modes[8][16],
                          int *weight, int *transparent)
{
    static const int linearWeights[4] = {0, 3, 5, 8};
    static const int punchThroughWeights[4] = {0, 4, 4, 8};
    int result;

    y = blockRow(y);
    x = blockColumn(x, twoBitMode);
    *transparent = 0;

    if (modes[y][x] == 0) {
        result = linearWeights[values[y][x]];
    } else if (twoBitMode) {
        if (((x ^ y) & 1) == 0)
            result = linearWeights[values[y][x]];
        else if (modes[y][x] == 1)
            result = (linearWeights[values[y - 1][x]] + linearWeights[values[y + 1][x]] +
                      linearWeights[values[y][x - 1]] + linearWeights[values[y][x + 1]] + 2) / 4;
        else if (modes[y][x] == 2)
            result = (linearWeights[values[y][x - 1]] + linearWeights[values[y][x + 1]] + 1) / 2;
        else
            result = (linearWeights[values[y - 1][x]] + linearWeights[values[y + 1][x]] + 1) / 2;
    } else {
        result = punchThroughWeights[values[y][x]];
        *transparent = values[y][x] == PunchThrough;
    }
    *weight = result;
}

// Alternates the bits of both coordinates and puts the remaining bits of the longer one above them.
// Index of a block in the twiddled order.
static U32 TwiddleUV(U32 YSize, U32 XSize, U32 YPos, U32 XPos)
{
    PVRT_ASSERT(573, YPos < YSize);
    PVRT_ASSERT(574, XPos < XSize);
    PVRT_ASSERT(576, POWER_OF_2(YSize));
    PVRT_ASSERT(577, POWER_OF_2(XSize));

    // Stand-in for an unknown cause: VRP removes the test, but it makes the block behind the loop less frequent.
    if (!YSize)
        return 0;

    U32 smallerSize, remaining;
    if (YSize < XSize) {
        smallerSize = YSize;
        remaining = XPos;
    } else {
        smallerSize = XSize;
        remaining = YPos;
    }

    U32 sourceBit = 1;
    U32 targetBit = 1;
    U32 twiddled = 0;
    int shift = 0;
    while (sourceBit < smallerSize) {
        if (YPos & sourceBit)
            twiddled |= targetBit;
        if (XPos & sourceBit)
            twiddled |= targetBit << 1;
        sourceBit <<= 1;
        targetBit <<= 2;
        shift++;
    }
    remaining >>= shift;
    return twiddled | (remaining << (2 * shift));
}

// Coordinates wrap around in textures that tile and stop at the edge in others; sizes are powers of two.
#define FROM_ZERO(position) ((position) > 0 ? (position) : 0)
#define KEEP_INSIDE(position, size, repeats)                                                       \
    ((repeats) ? ((position) & ((size) - 1))                                                       \
               : (((size) - 1) < FROM_ZERO(position) ? ((size) - 1) : FROM_ZERO(position)))

static void decompress(const AMTC_BLOCK_STRUCT *blocks, int twoBitMode, int width, int height, int tile, unsigned char *pixels)
{
    int values[8][16];
    int modes[8][16];
    int weight, transparent;
    const AMTC_BLOCK_STRUCT *current[2][2];
    const AMTC_BLOCK_STRUCT *previous[2][2] = {{0, 0}, {0, 0}};
    BlockColours colours[2][2];
    int colourA[4], colourB[4], result[4];
    int blockWidth;

    if (twoBitMode)
        blockWidth = BlockWidth2Bpp;
    else
        blockWidth = BlockWidth4Bpp;

    int columns = 2 > width / blockWidth ? 2 : width / blockWidth;
    int rows = 2 > height / BlockHeight ? 2 : height / BlockHeight;

    for (int y = 0; y < height; y++) {
        for (int x = 0; x < width; x++) {
            int column = x - blockWidth / 2;
            int row = y - BlockHeight / 2;
            column = KEEP_INSIDE(column, width, tile);
            row = KEEP_INSIDE(row, height, tile);
            column /= blockWidth;
            row /= BlockHeight;
            int nextColumn = KEEP_INSIDE(column + 1, columns, tile);
            int nextRow = KEEP_INSIDE(row + 1, rows, tile);

            current[0][0] = blocks + TwiddleUV(rows, columns, row, column);
            current[0][1] = blocks + TwiddleUV(rows, columns, row, nextColumn);
            current[1][0] = blocks + TwiddleUV(rows, columns, nextRow, column);
            current[1][1] = blocks + TwiddleUV(rows, columns, nextRow, nextColumn);

            // Neighbouring pixels mostly share their blocks, so unpack only new ones.
            if (memcmp(previous, current, sizeof(current)) != 0) {
                int startY = 0;
                for (int i = 0; i < 2; i++) {
                    int startX = 0;
                    for (int j = 0; j < 2; j++) {
                        unpackColours(current[i][j], colours[i][j].channels);
                        UnpackModulations(current[i][j], twoBitMode, values, modes, startX, startY);
                        startX += blockWidth;
                    }
                    startY += BlockHeight;
                }
                memcpy(previous, current, sizeof(current));
            }

            InterpolateColours(colours[0][0].channels[0], colours[0][1].channels[0],
                               colours[1][0].channels[0], colours[1][1].channels[0], twoBitMode, x, y, colourA);
            InterpolateColours(colours[0][0].channels[1], colours[0][1].channels[1],
                               colours[1][0].channels[1], colours[1][1].channels[1], twoBitMode, x, y, colourB);
            getModulation(x, y, twoBitMode, values, modes, &weight, &transparent);

            for (int i = 0; i < 4; i++) {
                result[i] = (colourA[i] * 8 + weight * (colourB[i] - colourA[i])) >> 3;
            }
            if (transparent)
                result[3] = 0;

            unsigned int offset = (x + y * width) << 2;
            pixels[offset] = result[0];
            pixels[offset + 1] = result[1];
            pixels[offset + 2] = result[2];
            pixels[offset + 3] = result[3];
        }
    }
}

void PVRTCDecompress(const void *compressed, int twoBitMode, int width, int height, unsigned char *pixels)
{
    decompress(static_cast<const AMTC_BLOCK_STRUCT *>(compressed), twoBitMode, width, height, 1, pixels);
}
