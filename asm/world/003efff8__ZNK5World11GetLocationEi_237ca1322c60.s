/* _ZNK5World11GetLocationEi
 * World::GetLocation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4179
 * Address: 0x003efff8  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 4179
 * Status: analysis listing
 */

003efff8 <_ZNK5World11GetLocationEi>:
  3efff8:	e5900024 	ldr	r0, [r0, #36]
  3efffc:	e0800281 	add	r0, r0, r1, lsl #5
  3f0000:	e12fff1e 	bx	lr
