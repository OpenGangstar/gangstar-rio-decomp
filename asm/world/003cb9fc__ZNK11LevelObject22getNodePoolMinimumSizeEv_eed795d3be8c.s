/* _ZNK11LevelObject22getNodePoolMinimumSizeEv
 * LevelObject::getNodePoolMinimumSize() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7296
 * Address: 0x003cb9fc  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 7296
 * Status: analysis listing
 */

003cb9fc <_ZNK11LevelObject22getNodePoolMinimumSizeEv>:
  3cb9fc:	e5903050 	ldr	r3, [r0, #80]
  3cba00:	e590200c 	ldr	r2, [r0, #12]
  3cba04:	e1a01303 	lsl	r1, r3, #6
  3cba08:	e5922010 	ldr	r2, [r2, #16]
  3cba0c:	e0413183 	sub	r3, r1, r3, lsl #3
  3cba10:	e0823003 	add	r3, r2, r3
  3cba14:	e5d30031 	ldrb	r0, [r3, #49]
  3cba18:	e12fff1e 	bx	lr
