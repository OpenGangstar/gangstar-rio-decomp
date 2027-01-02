// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::setTransparent switches the materials of the vehicle, its interior and its turret between
// opaque and blended shader techniques, and then sets their alpha.
//
// Does not match yet: 2812 bytes, retail 2820; first difference at +0x54. Every block has the same instructions, but
// the turret pointer is in r6 here and in r5 in retail, which moves it to r7 around the first two material loops (here
// only around the second, two instructions less). The cold blocks are in the order of retail.
//
// Sections in retail:
//   +0x000 to +0x074  names of the techniques, scene nodes of the vehicle and the turret
//   +0x074 to +0x178  loop over the materials that sets the technique
//   +0x178 to +0x38c  body, interior and turret material
//   +0x38c to +0x4b8  alpha of the materials of the vehicle
//   +0x4b8 to +0x5e0  alpha of the materials of the turret
//   +0x5e0 to +0x9f4  cold blocks, then the literals
// The eight missing bytes are "mov r7, r5" at +0x080 and "mov r5, r7" at +0x17c, around the first loop. The register
// allocator splits the turret pointer there in retail, because r5 holds the material inside the loop. Here the pointer
// gets r6, which the first loop leaves free, so only the pair around the second loop (+0x3a0 and +0x4b4) appears.
// One attempt in round 9 (30 variants that compile):
// order and form of the two scene node variables, a second pointer for the last loop, tests and counters. All of them
// give 2812 bytes.
//
// Six attempts in round 12 found both causes, but no natural source for them yet:
// 1. The cold blocks stand in the order of retail when the body of the first loop is reached in 39 instead of 29 percent
//    of the cases. That is the call heuristic combined with an early return in a helper that GCC expands late. Tried as
//    a scratch copy only, with "used" on an inferred helper: if (!(material && both names differ)) return; then only the
//    registers and the two moves differ. The same helper without "used" keeps the order of this draft. Early "continue" or a
//    helper with separate returns loses the second null test (2816 bytes); an inline isShadow() gives 2804 bytes.
// 2. The turret pointer gets r5 only if it is coloured before the material of the first loop (-fdump-rtl-ira). Here that
//    material is one pseudo register of frequency 5457 against 4156 for the turret pointer. In retail the value that the
//    name tests read and the one that the release reads must be two pseudo registers; here copyrename joins them.
//    A local pointer for the name tests does not separate them (2804 bytes).
// Round 13, six attempts. This draft now has the helper with the early return, which puts the cold blocks in order.
// For the registers it is enough that the material weighs less than the turret pointer, one register can stay one (this corrects
// point 2). The test isTransparent != transparent is estimated at 72 percent. Scratch forms:
// - Named bools for the name tests and for that test change nothing (2812 bytes each).
// - The first loop as a function with "used" lowers the 72 to 51 percent, because its block then holds a call: 2820 bytes as in
//   retail, the material at 3880 against about 4119 for the turret pointer, still coloured first, and 534 words differ.
// - The same with the name tests in an inline predicate that returns early: the material at 3629, the turret pointer gets r5
//   as in retail, but 2832 bytes, because the two results of the predicate are not threaded.
// - The alpha loops as one function called twice: 2904 bytes, with the first loop as a function 2920.
// Next step: a predicate that is one expression, in the second form.
//
// Round 19, six attempts (about 225 variants). The draft now leaves the first loop with "continue" when the name is one of the shadows. That
// puts the turret pointer in r5 with its two moves, and all registers and the order of the cold blocks agree with retail. It
// has 2824 bytes instead of 2820, and one cause is left: "continue" gives the material a second copy of its destructor, in which
// GCC knows that the pointer is not null. So "cmp r5, #0; beq" is missing at +0x114, and the cold block that sets the
// technique has its own test and release, where retail jumps back to +0x114; one strb is shared there as well.
// Forms with one destructor keep the test but lose the registers (2812 or 2816 bytes). The comments above describe the previous draft,
// whose helper returned early when a bool for the three tests was false.

#define VEHICLE_EXPANDS_MATERIAL_RELEASE
#define VEHICLE_FORWARDS_TO_RENDERER
#define VEHICLE_TESTS_POINTERS
// Round 20, six attempts (about 150 variants), none adopted. Retail keeps the null test before the release of the material behind
// strcmp, and GCC drops it here. A single test without continue keeps it (2,812 bytes), but has the turret in r6; with
// -fno-tree-copyrename, as a diagnosis, its first loop is exact. So retail has two registers for the material there, one that
// was tested and one that is released. The loop as a function, a helper for one material expanded early or late, predicates
// that hold the null test, early returns from the technique and materials passed directly do not give this.
// Round 24, six attempts (16, 48, 48, 30, 40 and 40 variants), none adopted. "if (material && shadow) continue; if (material)", which NPC::setTransparent
// needs, gives the same code as this draft, and with get() in the tests 2,820 bytes as in retail, but still two releases, one without
// the null test, and 416 words differ. Switches with one case, predicates by reference, by pointer and by value, and a named
// pointer have one release, but the turret in r6. Helpers for the test of isTransparent keep its estimate of 72 percent, also as
// a template that is declared extern; a switch there moves the whole block.
// Later round (worker w15, round 26), six attempts on the first loop, code unchanged. Lines are those of a diff without branch targets;
// this draft has 13. The release of NPC::setTransparent as a set gives 2,828 bytes and 54 lines, and the null test is still dropped.
// New: a second form has one destructor with its null test, the turret in r5 and the two moves, all as in retail:
//     if ((material && strcmp(..., "shadows") == 0) || (material && strcmp(..., "shadows_alpha") == 0)) continue;
//     if (material) setTechnique(...);
// or the same with an inline isNamed(material, name) that returns "material && strcmp(...) == 0". It has 2,812 bytes and 54 or 46
// lines. One cause is left there: GCC expects the first strcmp to differ in 50 percent of the cases (29 in this draft), so the
// second strcmp and the technique stay in line instead of moving behind the loops (+0x5f8 in retail). Eleven bodies of isNamed() give
// either that estimate or this draft's second destructor, never the right half of both. The next step is an estimate below 50 percent
// for that branch in the second form; a branch hint there has not been tried.
// Also tried: other pointer types for the name tests (2,804 bytes), a late getter for the scene node in front of the loop (no change), and
// the two name tests as separate statements (the turret is in r6).
// Correction (worker w15, round 27): the second form of round 26 does not have retail's null test. Its branch for a shadow jumps behind that
// test, and GCC only shares the rest of two equal destructors. Retail runs the test at +0x114 on that path. The same is true of
// NPC::setTransparent, whose retail code also jumps behind the test, so that function is no model for this one.
// Round 27, six attempts, code unchanged. 1 to 3: the estimate of the first strcmp. 39 percent (an early return in isNamed()) is enough to move
// the second strcmp behind the loops, as is 29 (only where the first strcmp dominates a block with a call, so not where the null path
// joins there). About 120 forms, in which the body of isNamed() and the way the
// pointer is passed were varied together: where the second strcmp moved, the best result was this draft's structure, 2,824 bytes and 13 lines.
// No form with "continue" gave the test, so the form with one condition and one destructor is probably the right one:
//     if (material && strcmp(..., "shadows") != 0 && strcmp(..., "shadows_alpha") != 0) setTechnique(material, technique);
// It has 2,812 bytes. Without register names it differs only in the two missing moves and the place of one assert block. The turret is in r6
// instead of r5. With register names 480 lines differ, so the draft keeps the form with 13.
// 4: getName() in another structure at the same address, to separate the two uses of the pointer: no change, 2,804 or 2,816 bytes.
// 5: that loop as a function with "used", 47 forms of its condition: 2,820 bytes in some, but at least 572 lines with the turret still in r6.
// 6: an early return for a missing turret in front of the last loop: no change. The open question is why retail gives the turret r5, that is, why GCC colours it first.
// Round 28, three attempts on the register of the turret in the form with one condition and one destructor, code unchanged. The 8 missing
// bytes are exactly the two moves. GCC stacks the values by the sum of their uses times the block frequency: the material of
// the first loop has about 4,920 there and the turret about 3,250, so the material would have to lose a third. The turret's uses are fixed by its
// own loop. A lower estimate of "isTransparent != transparent" would need about 47 percent or less instead of 72; 51 percent (a call in the block
// behind it) is not enough and moves the spill slots, which agree with retail at 72. So retail very probably has two registers for the material,
// as -fno-tree-copyrename gives them (diagnosis only). In this form copyrename4 joins the tested pointer (D.9038) with the
// one that partial redundancy elimination makes for the release (prephitmp).
//   1. The test of isTransparent in a static function and in a template declared extern: expanded early, still 72 percent. (One
//      build with a branch hint served as a measurement: 2,796 bytes and 700 lines.)
//   2. 10 builds that read the pointer as intrusive_ptr<const CMaterial> or <const ReferenceCounter> for the tests or the names,
//      with one condition and with "continue": 2,820 to 2,888 bytes, at least 34 lines; the release keeps no null test or there are extra loads.
//   3. 12 forms of the nesting (nested tests, "continue" for a null material, a second null test, named bools): three give the same code,
//      the others lose the null test. "if (!material || shadow || shadows_alpha) continue" has 2,820 bytes and the turret in r5, but 476 lines.
// The assert block: blockheap.py puts it in its place with a frequency of 321 instead of 214, or with 143 or less instead of 229 for the last
// assert of the alpha loop of the vehicle. Not tried in a build; round 12 reached that order with 39 instead of 29 percent.
#include "../../src/game/vehicles/Vehicle.h"

extern "C" int strcmp(const char *left, const char *right);

namespace glitch {
template <class T> class ISharedMemoryBlockHeader;
}

typedef glitch::video::detail::IMaterialParameters<
    glitch::video::CMaterial, glitch::ISharedMemoryBlockHeader<glitch::video::CMaterial> > MaterialParameters;

// Round 29, six attempts, code unchanged. The assert block is solved in the form with one condition and one destructor:
//     if (material && strcmp(..., "shadows") != 0 && strcmp(..., "shadows_alpha") != 0) {
//         glitch::video::CMaterial *const changed = material.get();
//         const unsigned char id = changed->getTechniqueID(technique);
//         if (id != 255)
//             material->technique = id;
//     }
// It has 2,812 bytes, and without register names it differs from retail only in the two missing moves. With register names
// 480 words differ because the turret is in r6, so the draft keeps the form with 13 lines. One cause is left: the turret's register.
//   1. Two named pointers in this function (32 builds): copyrename4 reports "2 different USER vars. No coalesce" when the second one is
//      read after getTechniqueID(), and the turret is then in r5 with both moves. The code around it is wrong, at least 132 words.
//   2. The same with the null assertions kept (15 builds), and 6. with the tested pointer set inside the condition (32 builds): the turret
//      stays in r6. The release reads the pointer again in the destructor, so a named local never becomes the name of that value.
//   3. -fno-tree-copyrename is not the answer: it changes code elsewhere that agrees with retail (the clamp of alpha and the technique numbers
//      of the body and the interior), so retail was built with that pass.
//   4. A helper that holds the name tests (28 builds): at best the form above without its solved assert block.
//   5. 13 structures of the condition with the named pointer: "continue" gives r5 but loses the null test, all others give r6.
// Round 30, four attempts. The draft is now the form with one condition and the solved assert block (2,812 bytes, two moves missing); the
// comments above that speak of 13 lines or of "continue" describe the draft before it, with 2,824 bytes.
// Both moves copy the turret (r5 to r7 and back around the first loop), not the material; the release uses r5, the register that was
// tested. So there is no second owner of the material to find in the code. In the first loop the material's only pseudo register costs
// 53,000 in the dump of the allocator and is coloured before the turret.
//   1. The release: 13 forms of its null test and its returns. The estimate stays at 90 percent; the cost falls to 49,710 at best.
//   2. Parts of the block behind "isTransparent != transparent" as functions: unchanged when GCC expands them early. With "used" on
//      the first loop (51 percent instead of 72) the cost is 37,680 and the turret still in r6.
//   3. That together with a release that is only inline: the turret is in r5 with both moves, 2,828 bytes, but the cold blocks
//      are in another order, which shows that 72 percent is right.
//   4. The turret's alpha loop with "continue", "while", "break" and others, 7 forms: the turret's own cost does not change.
// Round 34 (worker w01), two attempts (5 builds), code unchanged. The missing instructions are the two moves of the turret; all other
// differences are register names. New, from a comparison of the emitted library copies: intrusive_ptr<CMaterial>::operator= has 76 bytes in
// retail and calls the destructor, and 116 bytes here, where the destructor is expanded in it. The destructor itself agrees.
//   1. intrusive_ptr_release without always_inline (in a copy of the header): operator= has 124 bytes, this function 2,816 with two cold
//      blocks in another order. The null test of the release falls from 90 to 78 percent and the material's cost to 49,710, as in round 30.
//      The turret has 41,560, so the material is still about 16 percent too heavy.
//   2. "isTransparent ^ transparent", alone and with 1: GCC turns it back into "!=" with 72 percent, no change.
// Round 35 (worker w01), one attempt (2 builds), code unchanged; three of the six attempts of rounds 34 and 35 are used.
// - Places of release, compared with retail: those of the three loops, the body, the interior and the turret are expanded (with
//   the same code), and only the temporary behind the second getMaterial() calls operator= and the destructor. The draft agrees in each.
// - Sums of references times frequency / 10: the material 4,526, or 4,258 with the release of attempt 1; the turret about 3,235. (colour.py
//   prints 2,326 for the turret, but warns that its block numbers have moved; the loop's last block counts 910, not 101.) The release holds
//   about 1,750 of the material's sum. Even a null test of 51 percent there would leave about 3,770, so no estimate in
//   the release is enough, and the references themselves are the same as in retail. That again points to two registers for the material.
//   3. copyrename4 keeps two values apart only if both have names of this function's own variables. The destructor with a named local pointer
//      gives the same code. With a named pointer in the loop as well, GCC still joins the two ("pointer" and "current"), because a local of an
//      expanded function loses its name: 2,804 bytes, 595 of 636 equal in shape. Debug information (-g, diagnosis) changes nothing.
// GCC expands these three later than the inline members around them, which decides the order of the blocks and
// keeps the calls in the branch that looks for the second material name.
template glitch::collada::CResFile *boost::intrusive_ptr<glitch::collada::CResFile>::operator->() const;

template boost::intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
template boost::intrusive_ptr<glitch::video::CMaterial> &boost::intrusive_ptr<glitch::video::CMaterial>::operator=(const intrusive_ptr &other);

// The function and its name are inferred.
void Vehicle::setTransparent(bool transparent, float alpha)
{
    const char *technique;
    const char *bodyTechnique;
    const char *interiorTechnique;
    if (transparent) {
        alpha = clamp(alpha, 0.0f, 1.0f);
        technique = "L1_----_Al_----_----_----_Dm";
        bodyTechnique = "BodyFade";
        interiorTechnique = "InteriorFade";
    } else {
        alpha = 1.0f;
        technique = "L1_----_----_----_----_----_----";
        bodyTechnique = "Body";
        interiorTechnique = "Interior";
    }
    glitch::collada::CSceneNode *const node = static_cast<glitch::collada::CSceneNode *>(sceneNode.get());
    glitch::collada::CSceneNode *const turret =
        turretWeapon ? static_cast<glitch::collada::CSceneNode *>(turretWeapon->sceneNode.get()) : 0;

    if (isTransparent != transparent) {
        for (int i = 0; i < node->getMaterialCount(); ++i) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = node->getMaterial(i);
            if (material && strcmp(material->getName(), "shadows") != 0
                && strcmp(material->getName(), "shadows_alpha") != 0) {
                glitch::video::CMaterial *const changed = material.get();
                const unsigned char id = changed->getTechniqueID(technique);
                if (id != 255)
                    material->technique = id;
            }
        }
        if (unknown_568) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = unknown_568->getMaterial(0);
            if (material) {
                unsigned char id = material->getTechniqueID(bodyTechnique);
                if (id != 255) {
                    if (!gPhonePerf->unknown_109)
                        id += 6;
                    material->technique = id;
                }
            }
        }
        if (interior) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = interior->getParent()->getMaterial(0);
            if (material) {
                unsigned char id = material->getTechniqueID(interiorTechnique);
                if (id != 255) {
                    if (!gPhonePerf->unknown_109)
                        id += 6;
                    material->technique = id;
                }
            }
        }
        if (turret) {
            glitch::collada::CRootSceneNode *const root = reinterpret_cast<glitch::collada::CRootSceneNode *>(turret);
            boost::intrusive_ptr<glitch::video::CMaterial> material = root->getMaterial("car_texture", 0);
            if (!material)
                material = root->getMaterial("guns", 0);
            if (material) {
                unsigned char id = material->getTechniqueID(bodyTechnique);
                if (id != 255) {
                    material->technique = id;
                } else {
                    id = material->getTechniqueID(technique);
                    if (id != 255)
                        material->technique = id;
                }
            }
        }
        isTransparent = transparent;
    }
    if (node) {
        for (int i = 0; i < node->getMaterialCount(); ++i) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = node->getMaterial(i);
            if (material) {
                const unsigned short id = material->getParameterID("Object_Alpha", 0);
                if (id != 0xffff)
                    reinterpret_cast<MaterialParameters *>(material.operator->())->setParameter<float>(id, 0, alpha);
            }
        }
    }
    if (turret) {
        for (int i = 0; i < turret->getMaterialCount(); ++i) {
            boost::intrusive_ptr<glitch::video::CMaterial> material = turret->getMaterial(i);
            if (material) {
                const unsigned short id = material->getParameterID("Object_Alpha", 0);
                if (id != 0xffff)
                    reinterpret_cast<MaterialParameters *>(material.operator->())->setParameter<float>(id, 0, alpha);
            }
        }
    }
}
