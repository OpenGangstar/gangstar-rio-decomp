/* _ZN11SideMission15notifyDespawnedEP11LevelObject
 * SideMission::notifyDespawned(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2640
 * Address: 0x0047c1f0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2640
 * Status: analysis listing
 */

0047c1f0 <_ZN11SideMission15notifyDespawnedEP11LevelObject>:
  47c1f0:	e5903018 	ldr	r3, [r0, #24]
  47c1f4:	e1530001 	cmp	r3, r1
  47c1f8:	03a03000 	moveq	r3, #0	; 0x0
  47c1fc:	05803018 	streq	r3, [r0, #24]
  47c200:	e12fff1e 	bx	lr
