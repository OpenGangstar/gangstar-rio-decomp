/* _ZN17GameObjectManager10isAirplaneEi
 * GameObjectManager::isAirplane(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32934
 * Address: 0x005da9d4  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 32934
 * Status: analysis listing
 */

005da9d4 <_ZN17GameObjectManager10isAirplaneEi>:
  5da9d4:	e59f2024 	ldr	r2, [pc, #36]	; 5daa00 <_ZN17GameObjectManager10isAirplaneEi+0x2c>
  5da9d8:	e1a03180 	lsl	r3, r0, #3
  5da9dc:	e0633300 	rsb	r3, r3, r0, lsl #6
  5da9e0:	e79f2002 	ldr	r2, [pc, r2]
  5da9e4:	e5922010 	ldr	r2, [r2, #16]
  5da9e8:	e0823003 	add	r3, r2, r3
  5da9ec:	e5930010 	ldr	r0, [r3, #16]
  5da9f0:	e3500008 	cmp	r0, #8	; 0x8
  5da9f4:	13a00000 	movne	r0, #0	; 0x0
  5da9f8:	03a00001 	moveq	r0, #1	; 0x1
  5da9fc:	e12fff1e 	bx	lr
  5daa00:	008ae0c4 	.word	0x008ae0c4
