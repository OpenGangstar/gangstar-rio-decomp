// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=540
// LightZoneInfo::addLight does not match: 776 of 772 bytes. The calls are those of retail in the same order, and all code
// outside the growth of `lights` (+0x01c4..+0x02ac, with the constants that are loaded for it at +0x00f8) is exact.
// In the growth part only registers and spill slots differ: retail keeps the address of the vector in r9 and the new
// storage in fp and spills the message of _M_check_len() and the factor of the division; here it is the reverse.
// Cause: retail expands _M_insert_aux() late, after the branch estimates, so the call of _M_check_len() has a frequency
// of 682. Here the early inliner puts it into push_back(), and the frequency is 46.
// The explicit instances stand for uses in the original file; retail keeps both functions there (0x5152fc, 0x515288).
// The inlining limit is fitted.
// Round 10: five attempts with the original <string> and <vector>; they gave the same picture (157 of 193 words).
// Round 11: six attempts (limit reached). An explicit instance of _M_insert_aux(), with or without one of push_back(),
// gives 780 bytes: the growth part is then exact, but the compares in the two loops and in min() get swapped operands,
// and _M_dispose() is expanded at the last release, because it costs less than _M_insert_aux(). Forms of the loop,
// early expansion of the comparison layers, explicit instances of operator=, operator==, compare() and ~vector(), and
// `used` in place of the explicit instances do not combine the two.
// Round 12, five attempts, no gain. The growth part of src/game/core/LibraryContainers.h has the same statements; it
// stands outside the class there, which changes nothing here (11 forms). Retail has neither an own copy of push_back()
// nor of _M_insert_aux() for LightValues, so both had a single caller when they were expanded. A second caller of
// push_back() gives 776 or 784 bytes, one of _M_insert_aux() 780 as with the explicit instance. The bodies of the string
// functions, _M_dispose() without `used` and a delayed compare(), each with four limits, give 776 to 784 bytes at best.
// Round 14, one attempt of 40 variants: the instance of push_back(const LightValues &), which retail does not have, is not
// needed. Without it the limits 480 (536 to 548 with the instance of ~vector()) give the same code; 560 and more give
// 784 bytes. Instances of ~vector() for both vectors give 784 bytes at best.
// Before round 11 this draft had its own copy of the library and -fno-early-inlining with large-unit-insns=581: 772
// bytes, 16 words differ (the same swapped compares, and the spill slots sp+8 and sp+12).
// Round 9: a second caller of push_back() and max-inline-insns-auto=110 expand _M_insert_aux() late with the original
// headers, but leave both differences.
// Round 15, two attempts, no gain. The instruction too many is in the growth part. Retail keeps the address of the vector
// (r9) and the new storage (fp) in registers that survive calls. Here both are spilled, and the storage in ip has to be
// saved once and loaded twice around the calls. Retail pays less for spilling the message and the factor of the division.
// With an explicit instance of _M_insert_aux() the registers of the growth agree, but the compares and the last release
// differ (780 bytes) for every limit from 620 to 700. Further instances with eight limits and -fno-unit-at-a-time
// (48 variants) give 780 bytes at best.
// Round 16, three attempts, no gain. Extern instances of _M_insert_aux() and push_back() for LightValues, which mark a
// shared copy without one in this file, give 780 or 784 bytes at best (48 variants). The limits 0 to 8 for jump
// threading change no size (40 variants). Without the second capacity test in _M_insert_aux(), or with the growth written
// directly in push_back(), GCC expands more of the library: 976 to 1320 bytes (48 variants).
// Round 17, four attempts, no match. Extern templates of the string's and vector's members, alone and in pairs, give 776
// or 780 bytes at best (42 variants). New: with push_back() and ~vector() of the names declared as extern templates
// (retail keeps them at 0x5152fc and 0x515288) and the second capacity test of _M_insert_aux() removed, or marked as
// unlikely with __builtin_expect, the size is 772 bytes (limits 320, or 470 and 480). The order of the instructions is
// that of retail apart from the setup at +0x0100. What is left is an exchange: the address of the vector has fp and the
// new storage r9, and the spill slots sp+8 and sp+12 are exchanged. The allocator serves the storage first (cost 3980
// against 3400); retail serves the address first. Nine forms of the statements of the growth keep that order. The code
// below is unchanged, because the library header is shared with matched files.
#include "../../src/game/rendering/LightZoneInfoLibrary.h"

namespace std {

template<> LightValues *_Vector_base<LightValues, allocator<LightValues> >::_M_allocate(size_t count);

}

template void std::vector<GameString>::push_back(const GameString &);
template std::vector<GameString>::~vector();

void LightZoneInfo::addLight(std::string name)
{
    GameString newName(name.c_str());
    if (newName.empty()) {
        glf::Console::Println("Light Name is empty, make sure to press \"enter\" on the name field before pressing the "
                              "create button\n");
        return;
    }
    for (int i = 0; static_cast<unsigned int>(i) < lightNames.size(); ++i) {
        if (lightNames[i] == newName) {
            glf::Console::Println("Light Name is a duplicate, Light not Created!\n");
            return;
        }
    }
    lightNames.push_back(newName);
    for (int i = 0; static_cast<unsigned int>(i) < times.size(); ++i)
        times[i].lights.push_back(LightValues());
}

