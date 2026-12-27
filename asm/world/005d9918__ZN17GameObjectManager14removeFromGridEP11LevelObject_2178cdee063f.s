/* _ZN17GameObjectManager14removeFromGridEP11LevelObject
 * GameObjectManager::removeFromGrid(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10630
 * Address: 0x005d9918  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 10630
 * Status: analysis listing
 */

005d9918 <_ZN17GameObjectManager14removeFromGridEP11LevelObject>:
  5d9918:	e5910048 	ldr	r0, [r1, #72]
  5d991c:	e92d4010 	push	{r4, lr}
  5d9920:	e3500000 	cmp	r0, #0	; 0x0
  5d9924:	e1a04001 	mov	r4, r1
  5d9928:	08bd8010 	popeq	{r4, pc}
  5d992c:	ebfffec9 	bl	5d9458 <_ZN4Cell6removeEP11LevelObject>
  5d9930:	e3a03000 	mov	r3, #0	; 0x0
  5d9934:	e5843048 	str	r3, [r4, #72]
  5d9938:	e8bd8010 	pop	{r4, pc}
