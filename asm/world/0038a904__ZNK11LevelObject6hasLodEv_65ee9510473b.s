/* _ZNK11LevelObject6hasLodEv
 * LevelObject::hasLod() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23525
 * Address: 0x0038a904  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 23525
 * Status: analysis listing
 */

0038a904 <_ZNK11LevelObject6hasLodEv>:
  38a904:	e5900058 	ldr	r0, [r0, #88]
  38a908:	e2500000 	subs	r0, r0, #0	; 0x0
  38a90c:	13a00001 	movne	r0, #1	; 0x1
  38a910:	e12fff1e 	bx	lr
