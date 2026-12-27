/* _ZN17GameObjectManager12isProjectileEPK11LevelObject
 * GameObjectManager::isProjectile(LevelObject const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30675
 * Address: 0x005daa34  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 30675
 * Status: analysis listing
 */

005daa34 <_ZN17GameObjectManager12isProjectileEPK11LevelObject>:
  5daa34:	e5903050 	ldr	r3, [r0, #80]
  5daa38:	e59f2024 	ldr	r2, [pc, #36]	; 5daa64 <_ZN17GameObjectManager12isProjectileEPK11LevelObject+0x30>
  5daa3c:	e79f2002 	ldr	r2, [pc, r2]
  5daa40:	e1a01303 	lsl	r1, r3, #6
  5daa44:	e5922010 	ldr	r2, [r2, #16]
  5daa48:	e0413183 	sub	r3, r1, r3, lsl #3
  5daa4c:	e0823003 	add	r3, r2, r3
  5daa50:	e5930010 	ldr	r0, [r3, #16]
  5daa54:	e3500014 	cmp	r0, #20	; 0x14
  5daa58:	13a00000 	movne	r0, #0	; 0x0
  5daa5c:	03a00001 	moveq	r0, #1	; 0x1
  5daa60:	e12fff1e 	bx	lr
  5daa64:	008ae068 	.word	0x008ae068
