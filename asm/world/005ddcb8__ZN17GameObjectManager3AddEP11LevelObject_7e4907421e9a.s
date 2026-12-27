/* _ZN17GameObjectManager3AddEP11LevelObject
 * GameObjectManager::Add(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26206
 * Address: 0x005ddcb8  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 26206
 * Status: analysis listing
 */

005ddcb8 <_ZN17GameObjectManager3AddEP11LevelObject>:
  5ddcb8:	e92d4070 	push	{r4, r5, r6, lr}
  5ddcbc:	e1a05000 	mov	r5, r0
  5ddcc0:	e1a00001 	mov	r0, r1
  5ddcc4:	e1a04001 	mov	r4, r1
  5ddcc8:	ebf7b3f9 	bl	3cacb4 <_ZNK11LevelObject15getFrameActionsEv>
  5ddccc:	e1a01004 	mov	r1, r4
  5ddcd0:	e1a02000 	mov	r2, r0
  5ddcd4:	e1a00005 	mov	r0, r5
  5ddcd8:	e8bd4070 	pop	{r4, r5, r6, lr}
  5ddcdc:	eaffffdd 	b	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
