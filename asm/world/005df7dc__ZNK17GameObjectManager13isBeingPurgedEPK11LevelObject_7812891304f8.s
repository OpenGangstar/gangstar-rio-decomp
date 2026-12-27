/* _ZNK17GameObjectManager13isBeingPurgedEPK11LevelObject
 * GameObjectManager::isBeingPurged(LevelObject const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29367
 * Address: 0x005df7dc  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 29367
 * Status: analysis listing
 */

005df7dc <_ZNK17GameObjectManager13isBeingPurgedEPK11LevelObject>:
  5df7dc:	e5913034 	ldr	r3, [r1, #52]
  5df7e0:	e280008c 	add	r0, r0, #140	; 0x8c
  5df7e4:	e1530000 	cmp	r3, r0
  5df7e8:	13a00000 	movne	r0, #0	; 0x0
  5df7ec:	03a00001 	moveq	r0, #1	; 0x1
  5df7f0:	e12fff1e 	bx	lr
