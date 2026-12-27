/* _ZN17GameObjectManager9isCritterEP11LevelObject
 * GameObjectManager::isCritter(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17297
 * Address: 0x005da9bc  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 17297
 * Status: analysis listing
 */

005da9bc <_ZN17GameObjectManager9isCritterEP11LevelObject>:
  5da9bc:	e2503000 	subs	r3, r0, #0	; 0x0
  5da9c0:	012fff1e 	bxeq	lr
  5da9c4:	e5930050 	ldr	r0, [r3, #80]
  5da9c8:	eaffffff 	b	5da9cc <_ZN17GameObjectManager9isCritterEi>
