/* _ZN18SideMissionManager15notifyDespawnedEP11LevelObject
 * SideMissionManager::notifyDespawned(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35163
 * Address: 0x0047d1f8  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager; source candidate from embedded path
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Alias symbol indices: 35163
 * Status: analysis listing
 */

0047d1f8 <_ZN18SideMissionManager15notifyDespawnedEP11LevelObject>:
  47d1f8:	e59f3014 	ldr	r3, [pc, #20]	; 47d214 <_ZN18SideMissionManager15notifyDespawnedEP11LevelObject+0x1c>
  47d1fc:	e1a01000 	mov	r1, r0
  47d200:	e79f3003 	ldr	r3, [pc, r3]
  47d204:	e5930000 	ldr	r0, [r3]
  47d208:	e3500000 	cmp	r0, #0	; 0x0
  47d20c:	012fff1e 	bxeq	lr
  47d210:	eafffbf6 	b	47c1f0 <_ZN11SideMission15notifyDespawnedEP11LevelObject>
  47d214:	00a0a8dc 	.word	0x00a0a8dc
