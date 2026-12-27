/* _ZNK11LevelObject9isSpawnedEv
 * LevelObject::isSpawned() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4951
 * Address: 0x003cba48  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 4951
 * Status: analysis listing
 */

003cba48 <_ZNK11LevelObject9isSpawnedEv>:
  3cba48:	e5900008 	ldr	r0, [r0, #8]
  3cba4c:	e7e003d0 	ubfx	r0, r0, #7, #1
  3cba50:	e12fff1e 	bx	lr
