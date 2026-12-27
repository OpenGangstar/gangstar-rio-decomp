/* _ZNK11LevelObject11hasNodePoolEv
 * LevelObject::hasNodePool() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32503
 * Address: 0x003cb9b4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 32503
 * Status: analysis listing
 */

003cb9b4 <_ZNK11LevelObject11hasNodePoolEv>:
  3cb9b4:	e5903050 	ldr	r3, [r0, #80]
  3cb9b8:	e590200c 	ldr	r2, [r0, #12]
  3cb9bc:	e1a01303 	lsl	r1, r3, #6
  3cb9c0:	e5922010 	ldr	r2, [r2, #16]
  3cb9c4:	e0413183 	sub	r3, r1, r3, lsl #3
  3cb9c8:	e0823003 	add	r3, r2, r3
  3cb9cc:	e5d30030 	ldrb	r0, [r3, #48]
  3cb9d0:	e25000ff 	subs	r0, r0, #255	; 0xff
  3cb9d4:	13a00001 	movne	r0, #1	; 0x1
  3cb9d8:	e12fff1e 	bx	lr
