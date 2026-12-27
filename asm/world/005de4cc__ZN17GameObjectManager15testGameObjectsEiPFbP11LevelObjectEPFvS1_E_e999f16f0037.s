/* _ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E
 * GameObjectManager::testGameObjects(int, bool (*)(LevelObject*), void (*)(LevelObject*))
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23075
 * Address: 0x005de4cc  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 23075
 * Status: analysis listing
 */

005de4cc <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E>:
  5de4cc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5de4d0:	e1a05003 	mov	r5, r3
  5de4d4:	e59f304c 	ldr	r3, [pc, #76]	; 5de528 <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E+0x5c>
  5de4d8:	e1a04002 	mov	r4, r2
  5de4dc:	e79f0003 	ldr	r0, [pc, r3]
  5de4e0:	ebfffdfe 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  5de4e4:	e2506000 	subs	r6, r0, #0	; 0x0
  5de4e8:	1a000003 	bne	5de4fc <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E+0x30>
  5de4ec:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5de4f0:	e3570000 	cmp	r7, #0	; 0x0
  5de4f4:	e1a06007 	mov	r6, r7
  5de4f8:	0a000009 	beq	5de524 <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E+0x58>
  5de4fc:	e1a00006 	mov	r0, r6
  5de500:	e5967014 	ldr	r7, [r6, #20]
  5de504:	e12fff34 	blx	r4
  5de508:	e3500000 	cmp	r0, #0	; 0x0
  5de50c:	0afffff7 	beq	5de4f0 <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E+0x24>
  5de510:	e1a00006 	mov	r0, r6
  5de514:	e1a06007 	mov	r6, r7
  5de518:	e12fff35 	blx	r5
  5de51c:	e3570000 	cmp	r7, #0	; 0x0
  5de520:	1afffff5 	bne	5de4fc <_ZN17GameObjectManager15testGameObjectsEiPFbP11LevelObjectEPFvS1_E+0x30>
  5de524:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5de528:	008aa5c8 	.word	0x008aa5c8
