/* _ZNK11LevelObject13getNodePoolIDEv
 * LevelObject::getNodePoolID() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20069
 * Address: 0x003cb9dc  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 20069
 * Status: analysis listing
 */

003cb9dc <_ZNK11LevelObject13getNodePoolIDEv>:
  3cb9dc:	e5903050 	ldr	r3, [r0, #80]
  3cb9e0:	e590200c 	ldr	r2, [r0, #12]
  3cb9e4:	e1a01303 	lsl	r1, r3, #6
  3cb9e8:	e5922010 	ldr	r2, [r2, #16]
  3cb9ec:	e0413183 	sub	r3, r1, r3, lsl #3
  3cb9f0:	e0823003 	add	r3, r2, r3
  3cb9f4:	e5d30030 	ldrb	r0, [r3, #48]
  3cb9f8:	e12fff1e 	bx	lr
