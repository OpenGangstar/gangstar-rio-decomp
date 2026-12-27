/* _ZN9GS3DStuff12forceDespawnEP11LevelObject
 * GS3DStuff::forceDespawn(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7248
 * Address: 0x003b3fc4  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 7248
 * Status: analysis listing
 */

003b3fc4 <_ZN9GS3DStuff12forceDespawnEP11LevelObject>:
  3b3fc4:	e59f3010 	ldr	r3, [pc, #16]	; 3b3fdc <_ZN9GS3DStuff12forceDespawnEP11LevelObject+0x18>
  3b3fc8:	e1a01000 	mov	r1, r0
  3b3fcc:	e3a02000 	mov	r2, #0	; 0x0
  3b3fd0:	e79f3003 	ldr	r3, [pc, r3]
  3b3fd4:	e5930000 	ldr	r0, [r3]
  3b3fd8:	ea08ac15 	b	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  3b3fdc:	00ad3a48 	.word	0x00ad3a48
