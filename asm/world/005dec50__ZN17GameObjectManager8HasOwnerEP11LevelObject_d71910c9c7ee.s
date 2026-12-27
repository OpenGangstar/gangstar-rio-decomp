/* _ZN17GameObjectManager8HasOwnerEP11LevelObject
 * GameObjectManager::HasOwner(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32837
 * Address: 0x005dec50  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 32837
 * Status: analysis listing
 */

005dec50 <_ZN17GameObjectManager8HasOwnerEP11LevelObject>:
  5dec50:	e5910044 	ldr	r0, [r1, #68]
  5dec54:	e2500000 	subs	r0, r0, #0	; 0x0
  5dec58:	13a00001 	movne	r0, #1	; 0x1
  5dec5c:	e12fff1e 	bx	lr
